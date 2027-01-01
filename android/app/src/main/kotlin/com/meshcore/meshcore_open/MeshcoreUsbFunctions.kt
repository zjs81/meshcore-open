package com.meshcore.meshcore_open

import android.app.PendingIntent
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.hardware.usb.UsbConstants
import android.hardware.usb.UsbDevice
import android.hardware.usb.UsbDeviceConnection
import android.hardware.usb.UsbEndpoint
import android.hardware.usb.UsbInterface
import android.hardware.usb.UsbManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.util.Locale
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors
import java.util.concurrent.RejectedExecutionException

// Added to the cached engine by MainActivity.ensureEngine(), so the USB link
// lives as long as the engine, not the activity.
class MeshcoreUsbFunctions : FlutterPlugin {
    private companion object {
        const val usbRecipientInterface = 0x01
        const val usbPermissionRequestIdExtra =
            "com.meshcore.meshcore_open.USB_PERMISSION_REQUEST_ID"
    }

    private val usbMethodChannelName = "meshcore_open/android_usb_serial"
    private val usbEventChannelName = "meshcore_open/android_usb_serial_events"
    private val usbPermissionAction = "com.meshcore.meshcore_open.USB_PERMISSION"

    private lateinit var context: Context
    private var isReceiverRegistered = false
    private var methodChannel: MethodChannel? = null
    private var eventChannel: EventChannel? = null

    private val usbManager by lazy {
        context.getSystemService(Context.USB_SERVICE) as UsbManager
    }
    private val mainHandler = Handler(Looper.getMainLooper())
    private val usbIoExecutor: ExecutorService = Executors.newSingleThreadExecutor()
    private val connectionLock = Any()
    private val pendingConnectLock = Any()

    @Volatile private var isDetached = false
    @Volatile private var eventSink: EventChannel.EventSink? = null
    @Volatile private var usbConnection: UsbDeviceConnection? = null
    @Volatile private var usbInEndpoint: UsbEndpoint? = null
    @Volatile private var usbOutEndpoint: UsbEndpoint? = null
    @Volatile private var controlInterface: UsbInterface? = null
    @Volatile private var dataInterface: UsbInterface? = null
    private var readThread: Thread? = null
    @Volatile private var isReading = false
    @Volatile private var connectedDeviceName: String? = null
    private var openingDeviceName: String? = null
    private var connectionGeneration = 0L

    private var pendingConnectResult: MethodChannel.Result? = null
    private var pendingConnectPortName: String? = null
    private var pendingConnectBaudRate: Int = 115200
    private var pendingConnectRequestId: Int = 0
    private var pendingPermissionIntent: PendingIntent? = null
    private var nextPermissionRequestId: Int = 0

    private data class PortConfig(
        val controlInterface: UsbInterface?,
        val dataInterface: UsbInterface,
        val inEndpoint: UsbEndpoint,
        val outEndpoint: UsbEndpoint,
    )

    private data class PendingConnectRequest(
        val result: MethodChannel.Result,
        val portName: String,
        val baudRate: Int,
        val permissionIntent: PendingIntent?,
    )

    private val permissionReceiver =
        object : BroadcastReceiver() {
            override fun onReceive(context: Context?, intent: Intent?) {
                if (isDetached) {
                    return
                }
                when (intent?.action) {
                    UsbManager.ACTION_USB_DEVICE_DETACHED -> {
                        handleUsbDetached(intent)
                        return
                    }
                    usbPermissionAction -> Unit
                    else -> return
                }

                val broadcastDevice = extractUsbDevice(intent)
                val hasRequestId = intent.hasExtra(usbPermissionRequestIdExtra)
                val broadcastRequestId = intent.getIntExtra(usbPermissionRequestIdExtra, -1)

                val pending =
                    synchronized(pendingConnectLock) {
                        val activeResult = pendingConnectResult
                        val activePortName = pendingConnectPortName
                        if (activeResult == null || activePortName == null) {
                            return
                        }
                        if (hasRequestId && broadcastRequestId != pendingConnectRequestId) {
                            return
                        }
                        if (broadcastDevice != null &&
                            broadcastDevice.deviceName != activePortName
                        ) {
                            return
                        }

                        val consumed =
                            PendingConnectRequest(
                                result = activeResult,
                                portName = activePortName,
                                baudRate = pendingConnectBaudRate,
                                permissionIntent = pendingPermissionIntent,
                            )
                        pendingConnectResult = null
                        pendingConnectPortName = null
                        pendingConnectRequestId = 0
                        pendingPermissionIntent = null
                        consumed
                    }
                cancelPermissionIntent(pending.permissionIntent)

                val device = findUsbDevice(pending.portName)
                if (device == null) {
                    runOnMain {
                        pending.result.error(
                            "usb_device_missing",
                            null,
                            null,
                        )
                    }
                    return
                }

                val granted =
                    intent.getBooleanExtra(UsbManager.EXTRA_PERMISSION_GRANTED, false)
                if (!granted || !usbManager.hasPermission(device)) {
                    runOnMain {
                        pending.result.error("usb_permission_denied", null, null)
                    }
                    return
                }

                openUsbDevice(device, pending.baudRate, pending.result)
            }
        }

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        synchronized(connectionLock) {
            isDetached = false
        }
        registerUsbPermissionReceiver()

        methodChannel =
            MethodChannel(binding.binaryMessenger, usbMethodChannelName).also { channel ->
                channel.setMethodCallHandler { call, result ->
                    if (isDetached) {
                        return@setMethodCallHandler
                    }
                    when (call.method) {
                        "listPorts" -> result.success(listUsbPorts())
                        "connect" -> handleUsbConnect(call, result)
                        "write" -> handleUsbWrite(call, result)
                        "disconnect" -> handleUsbDisconnect(result)
                        else -> result.notImplemented()
                    }
                }
            }

        eventChannel =
            EventChannel(binding.binaryMessenger, usbEventChannelName).also { channel ->
                channel.setStreamHandler(
                    object : EventChannel.StreamHandler {
                        override fun onListen(arguments: Any?, events: EventChannel.EventSink) {
                            if (!isDetached) {
                                eventSink = events
                            }
                        }

                        override fun onCancel(arguments: Any?) {
                            eventSink = null
                        }
                    },
                )
            }
    }

    // Only runs when the engine is destroyed, and Dart with it.
    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        synchronized(connectionLock) {
            isDetached = true
            connectionGeneration++
        }

        if (isReceiverRegistered && ::context.isInitialized) {
            isReceiverRegistered = false
            try {
                context.unregisterReceiver(permissionReceiver)
            } catch (_: IllegalArgumentException) {
            }
        }

        val pendingResult = clearPendingConnect()
        if (pendingResult != null) {
            try {
                pendingResult.error(
                    "usb_detached",
                    "USB plugin detached before the connection completed",
                    null,
                )
            } catch (_: Exception) {
            }
        }

        methodChannel?.setMethodCallHandler(null)
        methodChannel = null
        eventChannel?.setStreamHandler(null)
        eventChannel = null
        eventSink = null

        usbIoExecutor.shutdownNow()
        closeUsbConnection()
        mainHandler.removeCallbacksAndMessages(null)
    }

    private fun registerUsbPermissionReceiver() {
        val filter =
            IntentFilter().apply {
                addAction(usbPermissionAction)
                addAction(UsbManager.ACTION_USB_DEVICE_DETACHED)
            }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            context.registerReceiver(permissionReceiver, filter, Context.RECEIVER_NOT_EXPORTED)
        } else {
            @Suppress("DEPRECATION")
            context.registerReceiver(permissionReceiver, filter)
        }
        isReceiverRegistered = true
    }

    private fun listUsbPorts(): List<String> {
        return usbManager.deviceList.values.map { device ->
            val productName = device.productName ?: "USB Serial Device"
            val vendorProduct =
                String.format(
                    Locale.US,
                    "VID:%04X PID:%04X",
                    device.vendorId,
                    device.productId,
                )
            "${device.deviceName} - $productName - $vendorProduct"
        }
    }

    private fun handleUsbConnect(call: MethodCall, result: MethodChannel.Result) {
        if (isDetached) {
            return
        }
        val portName = call.argument<String>("portName")
        val baudRate = call.argument<Int>("baudRate") ?: 115200
        if (portName.isNullOrBlank()) {
            result.error("usb_invalid_port", null, null)
            return
        }

        val device = findUsbDevice(portName)
        if (device == null) {
            result.error("usb_device_missing", null, null)
            return
        }

        val hasPending = synchronized(pendingConnectLock) { pendingConnectResult != null }
        if (hasPending) {
            result.error("usb_busy", null, null)
            return
        }

        if (usbManager.hasPermission(device)) {
            openUsbDevice(device, baudRate, result)
            return
        }

        val (requestId, permissionIntent) =
            synchronized(pendingConnectLock) {
                if (isDetached) {
                    return
                }
                if (pendingConnectResult != null) {
                    result.error("usb_busy", null, null)
                    return
                }

                val nextRequestId = ++nextPermissionRequestId
                val intent =
                    PendingIntent.getBroadcast(
                        context,
                        nextRequestId,
                        Intent(usbPermissionAction)
                            .setPackage(context.packageName)
                            .putExtra(usbPermissionRequestIdExtra, nextRequestId),
                        pendingIntentFlags(),
                    )
                pendingConnectResult = result
                pendingConnectPortName = device.deviceName
                pendingConnectBaudRate = baudRate
                pendingConnectRequestId = nextRequestId
                pendingPermissionIntent = intent
                Pair(nextRequestId, intent)
            }

        try {
            usbManager.requestPermission(device, permissionIntent)
        } catch (error: Exception) {
            val failedResult = clearPendingConnectIfMatching(requestId)
            failedResult?.error("usb_connect_failed", error.message, null)
        }
    }

    private fun handleUsbDisconnect(result: MethodChannel.Result) {
        if (isDetached) {
            return
        }
        synchronized(connectionLock) {
            connectionGeneration++
        }
        val cancelledResult = clearPendingConnect()
        if (cancelledResult != null) {
            runOnMain {
                cancelledResult.error(
                    "usb_disconnected",
                    "USB connection was cancelled by disconnect",
                    null,
                )
            }
        }
        scheduleCloseUsbConnection {
            result.success(null)
        }
    }

    private fun handleUsbWrite(call: MethodCall, result: MethodChannel.Result) {
        if (isDetached) {
            return
        }
        val data = call.argument<ByteArray>("data")
        val connection = usbConnection
        val endpoint = usbOutEndpoint
        if (data == null) {
            result.error("usb_invalid_data", null, null)
            return
        }
        if (connection == null || endpoint == null) {
            result.error("usb_not_connected", null, null)
            return
        }

        val scheduled =
            executeOnIoExecutor {
                try {
                    writeToDevice(data)
                    postToMain { result.success(null) }
                } catch (error: Exception) {
                    postToMain {
                        result.error("usb_write_failed", error.message, null)
                    }
                }
            }
        if (!scheduled && !isDetached) {
            result.error("usb_not_connected", null, null)
        }
    }

    private fun findUsbDevice(portName: String): UsbDevice? {
        val devices = usbManager.deviceList.values
        val exactMatch = devices.firstOrNull { it.deviceName == portName }
        if (exactMatch != null) {
            return exactMatch
        }

        val normalizedName = portName.substringBefore(" - ").trim()
        return devices.firstOrNull { it.deviceName == normalizedName }
    }

    private fun openUsbDevice(
        device: UsbDevice,
        baudRate: Int,
        result: MethodChannel.Result,
    ) {
        val openGeneration =
            synchronized(connectionLock) {
                if (isDetached) {
                    return
                }
                openingDeviceName = device.deviceName
                ++connectionGeneration
            }

        val scheduled =
            executeOnIoExecutor {
                var openedConnection: UsbDeviceConnection? = null
                var claimedControl: UsbInterface? = null
                var claimedData: UsbInterface? = null
                var published = false
                try {
                    if (isOpenCancelled(openGeneration)) {
                        postCancelledConnect(result)
                        return@executeOnIoExecutor
                    }

                    closeUsbConnection()

                    if (isOpenCancelled(openGeneration)) {
                        postCancelledConnect(result)
                        return@executeOnIoExecutor
                    }

                    val config = resolvePortConfig(device)
                    if (config == null) {
                        postToMain {
                            result.error(
                                "usb_driver_missing",
                                null,
                                null,
                            )
                        }
                        return@executeOnIoExecutor
                    }

                    val connection = usbManager.openDevice(device)
                    if (connection == null) {
                        postToMain {
                            result.error(
                                "usb_open_failed",
                                null,
                                null,
                            )
                        }
                        return@executeOnIoExecutor
                    }
                    openedConnection = connection

                    if (!connection.claimInterface(config.dataInterface, true)) {
                        releaseAndCloseConnection(connection, null, null)
                        openedConnection = null
                        postToMain {
                            result.error(
                                "usb_open_failed",
                                null,
                                null,
                            )
                        }
                        return@executeOnIoExecutor
                    }
                    claimedData = config.dataInterface

                    if (config.controlInterface != null &&
                        config.controlInterface.id != config.dataInterface.id
                    ) {
                        if (!connection.claimInterface(config.controlInterface, true)) {
                            releaseAndCloseConnection(connection, null, claimedData)
                            openedConnection = null
                            claimedData = null
                            postToMain {
                                result.error(
                                    "usb_open_failed",
                                    null,
                                    null,
                                )
                            }
                            return@executeOnIoExecutor
                        }
                        claimedControl = config.controlInterface
                    } else {
                        claimedControl = config.controlInterface
                    }

                    if (isOpenCancelled(openGeneration)) {
                        releaseAndCloseConnection(connection, claimedControl, claimedData)
                        openedConnection = null
                        postCancelledConnect(result)
                        return@executeOnIoExecutor
                    }

                    configureDevice(connection, config, baudRate)

                    var aborted = false
                    synchronized(connectionLock) {
                        if (isDetached || connectionGeneration != openGeneration) {
                            aborted = true
                        } else {
                            usbConnection = connection
                            usbInEndpoint = config.inEndpoint
                            usbOutEndpoint = config.outEndpoint
                            controlInterface = claimedControl
                            dataInterface = claimedData
                            connectedDeviceName = device.deviceName
                            openedConnection = null
                            published = true
                            startReadLoopLocked(connection, config.inEndpoint)
                        }
                    }

                    if (aborted) {
                        releaseAndCloseConnection(connection, claimedControl, claimedData)
                        openedConnection = null
                        postCancelledConnect(result)
                        return@executeOnIoExecutor
                    }

                    postToMain {
                        result.success(null)
                    }
                } catch (error: Exception) {
                    if (published) {
                        closeUsbConnection()
                    } else {
                        releaseAndCloseConnection(openedConnection, claimedControl, claimedData)
                    }
                    postToMain {
                        result.error("usb_connect_failed", error.message, null)
                    }
                } finally {
                    synchronized(connectionLock) {
                        if (connectionGeneration == openGeneration &&
                            openingDeviceName == device.deviceName
                        ) {
                            openingDeviceName = null
                        }
                    }
                }
            }

        if (!scheduled) {
            synchronized(connectionLock) {
                if (connectionGeneration == openGeneration &&
                    openingDeviceName == device.deviceName
                ) {
                    openingDeviceName = null
                }
            }
            runOnMain {
                result.error("usb_connect_failed", "USB I/O executor is shut down", null)
            }
        }
    }

    private fun resolvePortConfig(device: UsbDevice): PortConfig? {
        var preferredDataInterface: UsbInterface? = null
        var preferredInEndpoint: UsbEndpoint? = null
        var preferredOutEndpoint: UsbEndpoint? = null
        var fallbackDataInterface: UsbInterface? = null
        var fallbackInEndpoint: UsbEndpoint? = null
        var fallbackOutEndpoint: UsbEndpoint? = null
        var preferredControlInterface: UsbInterface? = null

        for (interfaceIndex in 0 until device.interfaceCount) {
            val usbInterface = device.getInterface(interfaceIndex)
            var inEndpoint: UsbEndpoint? = null
            var outEndpoint: UsbEndpoint? = null

            for (endpointIndex in 0 until usbInterface.endpointCount) {
                val endpoint = usbInterface.getEndpoint(endpointIndex)
                if (endpoint.type != UsbConstants.USB_ENDPOINT_XFER_BULK) {
                    continue
                }
                when (endpoint.direction) {
                    UsbConstants.USB_DIR_IN -> if (inEndpoint == null) inEndpoint = endpoint
                    UsbConstants.USB_DIR_OUT -> if (outEndpoint == null) outEndpoint = endpoint
                }
            }

            val hasDataPair = inEndpoint != null && outEndpoint != null
            when {
                usbInterface.interfaceClass == UsbConstants.USB_CLASS_COMM &&
                    preferredControlInterface == null -> {
                    preferredControlInterface = usbInterface
                }
                hasDataPair &&
                    usbInterface.interfaceClass == UsbConstants.USB_CLASS_CDC_DATA -> {
                    preferredDataInterface = usbInterface
                    preferredInEndpoint = inEndpoint
                    preferredOutEndpoint = outEndpoint
                }
                hasDataPair && fallbackDataInterface == null -> {
                    fallbackDataInterface = usbInterface
                    fallbackInEndpoint = inEndpoint
                    fallbackOutEndpoint = outEndpoint
                }
            }
        }

        val dataInterface = preferredDataInterface ?: fallbackDataInterface ?: return null
        val inEndpoint = preferredInEndpoint ?: fallbackInEndpoint ?: return null
        val outEndpoint = preferredOutEndpoint ?: fallbackOutEndpoint ?: return null
        return PortConfig(preferredControlInterface, dataInterface, inEndpoint, outEndpoint)
    }

    private fun configureDevice(
        connection: UsbDeviceConnection,
        config: PortConfig,
        baudRate: Int,
    ) {
        val control = config.controlInterface ?: return
        val lineCoding =
            byteArrayOf(
                (baudRate and 0xFF).toByte(),
                ((baudRate shr 8) and 0xFF).toByte(),
                ((baudRate shr 16) and 0xFF).toByte(),
                ((baudRate shr 24) and 0xFF).toByte(),
                0, // stop bits: 1
                0, // parity: none
                8, // data bits
            )

                val lineCodingResult =
            connection.controlTransfer(
                UsbConstants.USB_DIR_OUT or
                    UsbConstants.USB_TYPE_CLASS or
                    usbRecipientInterface,
                0x20,
                0,
                control.id,
                lineCoding,
                lineCoding.size,
                1000,
            )
        if (lineCodingResult < 0) {
            throw IllegalStateException("Failed to configure USB line coding")
        }

        val controlLineResult =
            connection.controlTransfer(
                UsbConstants.USB_DIR_OUT or
                    UsbConstants.USB_TYPE_CLASS or
                    usbRecipientInterface,
                0x22,
                0x0001, // DTR on, RTS off
                control.id,
                null,
                0,
                1000,
            )
        if (controlLineResult < 0) {
            throw IllegalStateException("Failed to configure USB control line state")
        }
    }

    private fun startReadLoopLocked(
        connection: UsbDeviceConnection,
        endpoint: UsbEndpoint,
    ) {
        isReading = true
        readThread =
            Thread({
                val packetSize = endpoint.maxPacketSize.coerceAtLeast(64)
                val buffer = ByteArray(packetSize * 4)
                try {
                    while (isReading && !isDetached) {
                        val bytesRead = connection.bulkTransfer(endpoint, buffer, buffer.size, 250)
                        if (!isReading || isDetached) {
                            break
                        }
                        if (bytesRead <= 0) {
                            continue
                        }
                        val packet = buffer.copyOf(bytesRead)
                        postToMain {
                            eventSink?.success(packet)
                        }
                    }
                } catch (error: Exception) {
                    if (isReading && !isDetached) {
                        postToMain {
                            eventSink?.error(
                                "usb_io_error",
                                error.message ?: "USB serial I/O error",
                                null,
                            )
                        }
                        scheduleCloseUsbConnection()
                    }
                }
            }, "MeshCoreUsbRead").also { thread ->
                thread.isDaemon = true
                thread.start()
            }
    }

    private fun writeToDevice(data: ByteArray) {
        val connection = usbConnection ?: throw IllegalStateException("USB connection missing")
        val endpoint = usbOutEndpoint ?: throw IllegalStateException("USB output endpoint missing")
        var offset = 0
        val maxPacketSize = endpoint.maxPacketSize.coerceAtLeast(64)
        while (offset < data.size) {
            val chunkSize = minOf(maxPacketSize, data.size - offset)
            val chunk = data.copyOfRange(offset, offset + chunkSize)
            val bytesWritten = connection.bulkTransfer(endpoint, chunk, chunkSize, 1000)
            if (bytesWritten != chunkSize) {
                throw IllegalStateException("Short USB write: wrote $bytesWritten of $chunkSize bytes")
            }
            offset += chunkSize
        }
    }

    private fun scheduleCloseUsbConnection(onComplete: (() -> Unit)? = null) {
        val scheduled =
            executeOnIoExecutor {
                closeUsbConnection()
                if (onComplete != null) {
                    postToMain(onComplete)
                }
            }
        if (!scheduled && onComplete != null) {
            postToMain(onComplete)
        }
    }

    private fun closeUsbConnection() {
        synchronized(connectionLock) {
            isReading = false
            val threadToJoin = readThread
            threadToJoin?.interrupt()
            if (threadToJoin != null && threadToJoin !== Thread.currentThread()) {
                try {
                    threadToJoin.join(300)
                } catch (_: InterruptedException) {
                    Thread.currentThread().interrupt()
                }
            }
            readThread = null

            val connection = usbConnection
            val claimedControl = controlInterface
            val claimedData = dataInterface

            usbInEndpoint = null
            usbOutEndpoint = null
            controlInterface = null
            dataInterface = null
            usbConnection = null
            connectedDeviceName = null

            releaseAndCloseConnection(connection, claimedControl, claimedData)
        }
    }

    private fun releaseAndCloseConnection(
        connection: UsbDeviceConnection?,
        claimedControl: UsbInterface?,
        claimedData: UsbInterface?,
    ) {
        if (connection == null) {
            return
        }
        if (claimedControl != null) {
            try {
                connection.releaseInterface(claimedControl)
            } catch (_: Exception) {
            }
        }
        if (claimedData != null && claimedData.id != claimedControl?.id) {
            try {
                connection.releaseInterface(claimedData)
            } catch (_: Exception) {
            }
        }
        try {
            connection.close()
        } catch (_: Exception) {
        }
    }

    private fun handleUsbDetached(intent: Intent) {
        if (isDetached) {
            return
        }
        val detachedDevice = extractUsbDevice(intent)
        val detachedName = detachedDevice?.deviceName ?: return

        val (detachedPendingResult, detachedIntent) =
            synchronized(pendingConnectLock) {
                if (pendingConnectPortName == detachedName) {
                    val result = pendingConnectResult
                    val pendingIntent = pendingPermissionIntent
                    pendingConnectResult = null
                    pendingConnectPortName = null
                    pendingConnectRequestId = 0
                    pendingPermissionIntent = null
                    Pair(result, pendingIntent)
                } else {
                    Pair(null, null)
                }
            }
        cancelPermissionIntent(detachedIntent)

        if (detachedPendingResult != null) {
            runOnMain {
                detachedPendingResult.error(
                    "usb_device_detached",
                    "USB device was removed before the connection completed",
                    null,
                )
            }
        }

        val shouldCloseConnected =
            synchronized(connectionLock) {
                if (openingDeviceName == detachedName) {
                    connectionGeneration++
                }
                connectedDeviceName == detachedName
            }

        if (shouldCloseConnected) {
            scheduleCloseUsbConnection {
                eventSink?.error(
                    "usb_device_detached",
                    "USB device was disconnected",
                    null,
                )
            }
        }
    }

    private fun extractUsbDevice(intent: Intent): UsbDevice? {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            intent.getParcelableExtra(UsbManager.EXTRA_DEVICE, UsbDevice::class.java)
        } else {
            @Suppress("DEPRECATION")
            intent.getParcelableExtra<UsbDevice>(UsbManager.EXTRA_DEVICE)
        }
    }

    private fun clearPendingConnect(): MethodChannel.Result? {
        val (clearedResult, clearedIntent) =
            synchronized(pendingConnectLock) {
                val result = pendingConnectResult
                val intent = pendingPermissionIntent
                pendingConnectResult = null
                pendingConnectPortName = null
                pendingConnectRequestId = 0
                pendingPermissionIntent = null
                Pair(result, intent)
            }
        cancelPermissionIntent(clearedIntent)
        return clearedResult
    }

    private fun clearPendingConnectIfMatching(requestId: Int): MethodChannel.Result? {
        val (clearedResult, clearedIntent) =
            synchronized(pendingConnectLock) {
                if (pendingConnectRequestId != requestId) {
                    return null
                }
                val result = pendingConnectResult
                val intent = pendingPermissionIntent
                pendingConnectResult = null
                pendingConnectPortName = null
                pendingConnectRequestId = 0
                pendingPermissionIntent = null
                Pair(result, intent)
            }
        cancelPermissionIntent(clearedIntent)
        return clearedResult
    }

    private fun cancelPermissionIntent(intent: PendingIntent?) {
        try {
            intent?.cancel()
        } catch (_: Exception) {
        }
    }

    private fun isOpenCancelled(openGeneration: Long): Boolean {
        synchronized(connectionLock) {
            return isDetached || connectionGeneration != openGeneration
        }
    }

    private fun postCancelledConnect(result: MethodChannel.Result) {
        postToMain {
            result.error(
                "usb_disconnected",
                "USB connection was cancelled",
                null,
            )
        }
    }

    private fun executeOnIoExecutor(task: () -> Unit): Boolean {
        if (isDetached || usbIoExecutor.isShutdown) {
            return false
        }
        return try {
            usbIoExecutor.execute {
                if (!isDetached) {
                    task()
                }
            }
            true
        } catch (_: RejectedExecutionException) {
            false
        }
    }

    private fun postToMain(action: () -> Unit) {
        if (isDetached) {
            return
        }
        mainHandler.post {
            if (!isDetached) {
                action()
            }
        }
    }

    private fun runOnMain(action: () -> Unit) {
        if (isDetached) {
            return
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            action()
        } else {
            postToMain(action)
        }
    }

    private fun pendingIntentFlags(): Int {
        var flags = PendingIntent.FLAG_UPDATE_CURRENT
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            flags = flags or PendingIntent.FLAG_MUTABLE
        }
        return flags
    }
}
