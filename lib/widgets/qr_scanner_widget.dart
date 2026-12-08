import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:zxing2/qrcode.dart'
    show
        BinaryBitmap,
        DecodeHintType,
        DecodeHints,
        HybridBinarizer,
        QRCodeReader,
        ReaderException,
        ResultMetadataType,
        RGBLuminanceSource;

import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import '../utils/platform_info.dart';
import 'empty_state.dart';

/// Size of the square scan window cut out of the overlay.
const double _scanWindowSize = 250;

/// The web app's copy of the zxing-wasm decoder (web/zxing-wasm/), relative
/// to the page's base href. Browsers without BarcodeDetector use it.
const String zxingWasmScriptUrl = 'zxing-wasm/3.1.6/index.js';

/// Full-screen spinner shown in place of the scanner while a scanned code is
/// being processed (stops the camera and prevents duplicate detections).
class QrScannerProcessingBody extends StatelessWidget {
  const QrScannerProcessingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: const Center(child: CircularProgressIndicator()),
    );
  }
}

/// Short warning snackbar for a QR code that isn't the expected kind.
void showInvalidQrSnackBar(BuildContext context, String message) {
  showDismissibleSnackBar(
    context,
    content: Text(message),
    backgroundColor: MeshPalette.warn,
    duration: const Duration(seconds: 2),
  );
}

/// Longest side a picture is scaled down to before zxing2 reads it, so large
/// photos decode quickly.
const int _maxQrPictureSide = 1600;

/// mobile_scanner reads pictures only on Android, iOS and macOS and has no
/// camera on Windows and Linux. Web, Windows and Linux read pictures with
/// zxing2 instead.
bool get _pluginSupportsPlatform =>
    !PlatformInfo.isWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS);

/// Lets the user choose a picture and returns the first QR code in it that
/// [validator] accepts. Shows a snackbar and returns null when the picker
/// fails, the picture has no QR code, or no code is valid.
Future<String?> pickQrCodeFromPicture(
  BuildContext context, {
  required bool Function(String data) validator,
  required String invalidMessage,
}) async {
  final XFile? image;
  try {
    image = await ImagePicker().pickImage(source: ImageSource.gallery);
  } catch (e) {
    if (context.mounted) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.contacts_qrGalleryFailed),
        backgroundColor: MeshPalette.warn,
        duration: const Duration(seconds: 2),
      );
    }
    return null;
  }
  if (image == null || !context.mounted) return null;

  List<String> values;
  try {
    values = await _readQrCodes(image);
  } catch (e) {
    values = const [];
  }
  if (!context.mounted) return null;

  for (final value in values) {
    if (validator(value)) return value;
  }
  if (values.isNotEmpty) {
    showInvalidQrSnackBar(context, invalidMessage);
  } else {
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.contacts_noQrCodeFound),
      backgroundColor: MeshPalette.warn,
      duration: const Duration(seconds: 2),
    );
  }
  return null;
}

Future<List<String>> _readQrCodes(XFile image) async {
  if (!_pluginSupportsPlatform) {
    final value = await decodeQrPicture(await image.readAsBytes());
    return value == null ? const [] : [value];
  }
  final controller = MobileScannerController();
  try {
    final capture = await controller.analyzeImage(image.path);
    return [
      for (final barcode in capture?.barcodes ?? const <Barcode>[])
        if (barcode.rawValue case final value? when value.isNotEmpty) value,
    ];
  } finally {
    controller.dispose();
  }
}

/// Decodes a picture with Flutter's image codecs and reads a QR code from its
/// pixels with zxing2. Returns null when there is no readable QR code.
@visibleForTesting
Future<String?> decodeQrPicture(Uint8List bytes) async {
  final codec = await ui.instantiateImageCodecWithSize(
    await ui.ImmutableBuffer.fromUint8List(bytes),
    getTargetSize: (width, height) {
      final scale = _maxQrPictureSide / math.max(width, height);
      if (scale >= 1) return const ui.TargetImageSize();
      return ui.TargetImageSize(
        width: (width * scale).round(),
        height: (height * scale).round(),
      );
    },
  );
  final frame = await codec.getNextFrame();
  codec.dispose();
  final picture = frame.image;
  final pixels = await picture.toByteData(format: ui.ImageByteFormat.rawRgba);
  final width = picture.width;
  final height = picture.height;
  picture.dispose();
  if (pixels == null) return null;

  // RGBA bytes read as ints swap red and blue, which zxing2's luminance
  // weighs the same.
  final source = RGBLuminanceSource(
    width,
    height,
    pixels.buffer.asInt32List(pixels.offsetInBytes, width * height),
  );
  try {
    final result = QRCodeReader().decode(
      BinaryBitmap(HybridBinarizer(source)),
      hints: DecodeHints()..put(DecodeHintType.tryHarder),
    );
    // zxing2 turns non-ASCII bytes into U+FFFD, so read a code that is one
    // byte segment, as the app makes them, as UTF-8. The text is one
    // character per byte only when no other segment is present.
    if (result.resultMetadata[ResultMetadataType.byteSegments] case [
      final List<int> bytes,
    ] when bytes.length == result.text.length) {
      return utf8.decode(Uint8List.fromList(bytes), allowMalformed: true);
    }
    return result.text;
  } on ReaderException {
    return null;
  }
}

/// A reusable QR code scanner widget that can be embedded anywhere.
///
/// Features:
/// - Configurable scan window overlay
/// - Flash toggle button
/// - Camera switch button (front/back)
/// - Customizable callbacks for scan results
/// - Optional validation function for QR data
/// - Automatic pause when not visible
/// - Debouncing to prevent duplicate scans
class QrScannerWidget extends StatefulWidget {
  /// Called when a valid QR code is scanned
  final void Function(String data) onScanned;

  /// Optional validator - return true if the QR data is valid
  final bool Function(String data)? validator;

  /// Optional error callback when validation fails
  final void Function(String data)? onValidationFailed;

  /// Whether to show the flash toggle button
  final bool showFlashButton;

  /// Whether to show the camera switch button
  final bool showCameraSwitchButton;

  /// Custom overlay widget (defaults to scan window frame)
  final Widget? overlay;

  /// Use the app-themed overlay (accent corner brackets and a high-contrast
  /// instructions pill) instead of the plain default. Ignored when [overlay]
  /// is given.
  final bool themed;

  /// Instructions text shown below the scan window
  final String? instructions;

  /// Whether to continue scanning after first successful scan
  final bool continuousScanning;

  /// Debounce duration to prevent duplicate scans
  final Duration debounceDuration;

  /// Opens the picture picker; offered as a button where there is no camera
  final VoidCallback? onPickPicture;

  const QrScannerWidget({
    super.key,
    required this.onScanned,
    this.validator,
    this.onValidationFailed,
    this.showFlashButton = true,
    this.showCameraSwitchButton = true,
    this.overlay,
    this.themed = false,
    this.instructions,
    this.continuousScanning = false,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.onPickPicture,
  });

  @override
  State<QrScannerWidget> createState() => _QrScannerWidgetState();
}

class _QrScannerWidgetState extends State<QrScannerWidget>
    with WidgetsBindingObserver {
  late MobileScannerController _controller;
  bool _hasScanned = false;
  String? _lastScannedData;
  DateTime? _lastScanTime;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Load the decoder from the app's own host, not jsDelivr.
    if (PlatformInfo.isWeb) {
      MobileScannerPlatform.instance.setBarcodeLibraryScriptUrl(
        zxingWasmScriptUrl,
      );
    }
    _controller = MobileScannerController(
      detectionSpeed: DetectionSpeed.normal,
      facing: CameraFacing.back,
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Handle app lifecycle changes - pause/resume scanner
    if (!_controller.value.hasCameraPermission) return;

    switch (state) {
      case AppLifecycleState.resumed:
        _controller.start();
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        _controller.stop();
        break;
    }
  }

  void _handleDetection(BarcodeCapture capture) {
    // Prevent duplicate scans
    if (_hasScanned && !widget.continuousScanning) return;

    final List<Barcode> barcodes = capture.barcodes;
    for (final barcode in barcodes) {
      final String? rawValue = barcode.rawValue;
      if (rawValue == null || rawValue.isEmpty) continue;

      // Debounce - ignore if same data scanned too quickly
      final now = DateTime.now();
      if (_lastScannedData == rawValue &&
          _lastScanTime != null &&
          now.difference(_lastScanTime!) < widget.debounceDuration) {
        continue;
      }

      _lastScannedData = rawValue;
      _lastScanTime = now;

      // Validate if validator provided
      if (widget.validator != null && !widget.validator!(rawValue)) {
        widget.onValidationFailed?.call(rawValue);
        continue;
      }

      // Mark as scanned to prevent duplicates
      if (!widget.continuousScanning) {
        setState(() {
          _hasScanned = true;
        });
        _controller.stop();
      }

      // Notify callback
      widget.onScanned(rawValue);
      return;
    }
  }

  /// Reset the scanner to allow scanning again
  void resetScanner() {
    setState(() {
      _hasScanned = false;
      _lastScannedData = null;
      _lastScanTime = null;
    });
    _controller.start();
  }

  @override
  Widget build(BuildContext context) {
    // mobile_scanner has no camera on Windows and Linux, so say so instead of
    // starting a camera that never opens.
    if (!PlatformInfo.isWeb && !_pluginSupportsPlatform) {
      final onPickPicture = widget.onPickPicture;
      return EmptyState(
        icon: Icons.videocam_off,
        title: context.l10n.qr_cameraUnavailableTitle,
        subtitle: context.l10n.qr_cameraUnavailableDesktop,
        action: onPickPicture == null
            ? null
            : FilledButton.icon(
                onPressed: onPickPicture,
                icon: const Icon(Icons.photo_library),
                label: Text(context.l10n.contacts_qrFromGallery),
              ),
      );
    }

    // The camera preview is dark, so keep the system bar icons light, and lift
    // the controls above the navigation bar the app draws behind.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Stack(
        children: [
          // Scanner view
          MobileScanner(
            controller: _controller,
            onDetect: _handleDetection,
            errorBuilder: (context, error) {
              return _buildErrorWidget(context, error);
            },
          ),

          // Overlay
          widget.overlay ?? _buildDefaultOverlay(context),

          // Control buttons
          Positioned(
            bottom: 16 + MediaQuery.viewPaddingOf(context).bottom,
            left: 0,
            right: 0,
            child: _buildControls(context),
          ),
        ],
      ),
    );
  }

  Widget _buildDefaultOverlay(BuildContext context) {
    final instructions = widget.instructions;
    return Stack(
      fit: StackFit.expand,
      children: [
        // Dimmed background with a transparent cutout for the scan window.
        ColorFiltered(
          colorFilter: ColorFilter.mode(
            MeshPalette.bg.withValues(alpha: 0.55),
            BlendMode.srcOut,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: MeshPalette.bg,
                  backgroundBlendMode: BlendMode.dstOut,
                ),
              ),
              Center(
                child: Container(
                  height: _scanWindowSize,
                  width: _scanWindowSize,
                  decoration: BoxDecoration(
                    // Any opaque colour: it only defines the cutout shape.
                    color: MeshPalette.ink,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (widget.themed)
          const ScannerCornerOverlay(
            scanWindowSize: _scanWindowSize,
            borderColor: MeshPalette.blue,
            borderWidth: 3,
            cornerLength: 28,
          ),
        // Instructions pill below the scan window.
        if (instructions != null)
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: _scanWindowSize + 24),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: MeshPalette.bg.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(
                      widget.themed ? MeshRadii.pill : 8,
                    ),
                  ),
                  child: Text(
                    instructions,
                    style: const TextStyle(
                      color: MeshPalette.ink,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildControls(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, state, child) {
        // The controller throws until the camera has started. Web, Mac and
        // most front cameras report no torch.
        final showFlash =
            widget.showFlashButton &&
            state.torchState != TorchState.unavailable;
        final showSwitch =
            widget.showCameraSwitchButton &&
            state.isInitialized &&
            state.error == null;
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (showFlash)
              IconButton.filled(
                tooltip: context.l10n.qr_flash,
                onPressed: state.isRunning ? _controller.toggleTorch : null,
                icon: Icon(
                  state.torchState == TorchState.on
                      ? Icons.flash_on
                      : Icons.flash_off,
                ),
                style: _controlStyle,
              ),
            if (showFlash && showSwitch) const SizedBox(width: 24),
            if (showSwitch)
              IconButton.filled(
                tooltip: context.l10n.qr_switchCamera,
                // Disabled while the camera is stopped or restarting.
                onPressed: state.isRunning ? _controller.switchCamera : null,
                icon: const Icon(Icons.cameraswitch),
                style: _controlStyle,
              ),
          ],
        );
      },
    );
  }

  static final ButtonStyle _controlStyle = IconButton.styleFrom(
    backgroundColor: MeshPalette.bg.withValues(alpha: 0.7),
    foregroundColor: MeshPalette.ink,
    disabledBackgroundColor: MeshPalette.bg.withValues(alpha: 0.7),
    disabledForegroundColor: MeshPalette.ink4,
    minimumSize: const Size(56, 56),
    iconSize: 28,
  );

  Widget _buildErrorWidget(BuildContext context, MobileScannerException error) {
    String message;
    IconData icon;

    switch (error.errorCode) {
      case MobileScannerErrorCode.permissionDenied:
        message = context.l10n.qr_cameraPermissionDenied;
        icon = Icons.no_photography;
        break;
      case MobileScannerErrorCode.unsupported:
        message = context.l10n.qr_cameraUnsupported;
        icon = Icons.videocam_off;
        break;
      default:
        message = context.l10n.qr_cameraStartFailed(
          error.errorDetails?.message ?? '',
        );
        icon = Icons.error_outline;
    }

    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.surface,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 64, color: scheme.onSurfaceVariant),
              const SizedBox(height: 16),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(color: scheme.onSurface, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A simpler scanner overlay with just corner brackets
class ScannerCornerOverlay extends StatelessWidget {
  final double scanWindowSize;
  final Color borderColor;
  final double borderWidth;
  final double cornerLength;

  const ScannerCornerOverlay({
    super.key,
    this.scanWindowSize = 250,
    this.borderColor = MeshPalette.ink,
    this.borderWidth = 3,
    this.cornerLength = 30,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: scanWindowSize,
        height: scanWindowSize,
        child: CustomPaint(
          painter: _CornerPainter(
            color: borderColor,
            strokeWidth: borderWidth,
            cornerLength: cornerLength,
          ),
        ),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double cornerLength;

  _CornerPainter({
    required this.color,
    required this.strokeWidth,
    required this.cornerLength,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();

    // Top-left corner
    path.moveTo(0, cornerLength);
    path.lineTo(0, 0);
    path.lineTo(cornerLength, 0);

    // Top-right corner
    path.moveTo(size.width - cornerLength, 0);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, cornerLength);

    // Bottom-right corner
    path.moveTo(size.width, size.height - cornerLength);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width - cornerLength, size.height);

    // Bottom-left corner
    path.moveTo(cornerLength, size.height);
    path.lineTo(0, size.height);
    path.lineTo(0, size.height - cornerLength);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
