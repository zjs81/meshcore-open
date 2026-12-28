import 'dart:typed_data';
import 'package:meshcore_open/utils/app_logger.dart';

import '../connector/meshcore_protocol.dart';

class CayenneLpp {
  static const int lppDigitalInput = 0; // 1 byte
  static const int lppDigitalOutput = 1; // 1 byte
  static const int lppAnalogInput = 2; // 2 bytes, 0.01 signed
  static const int lppAnalogOutput = 3; // 2 bytes, 0.01 signed
  static const int lppGenericSensor = 100; // 4 bytes, unsigned
  static const int lppLuminosity = 101; // 2 bytes, 1 lux unsigned
  static const int lppPresence = 102; // 1 byte, bool
  static const int lppTemperature = 103; // 2 bytes, 0.1°C signed
  static const int lppRelativeHumidity = 104; // 1 byte, 0.5% unsigned
  static const int lppAccelerometer = 113; // 2 bytes per axis, 0.001G
  static const int lppBarometricPressure = 115; // 2 bytes 0.1hPa unsigned
  static const int lppVoltage = 116; // 2 bytes 0.01V unsigned
  static const int lppCurrent = 117; // 2 bytes 0.001A unsigned
  static const int lppFrequency = 118; // 4 bytes 1Hz unsigned
  static const int lppPercentage = 120; // 1 byte 1-100% unsigned
  static const int lppAltitude = 121; // 2 byte 1m signed
  static const int lppConcentration = 125; // 2 bytes, 1 ppm unsigned
  static const int lppPower = 128; // 2 byte, 1W, unsigned
  static const int lppDistance = 130; // 4 byte, 0.001m, unsigned
  static const int lppEnergy = 131; // 4 byte, 0.001kWh, unsigned
  static const int lppDirection = 132; // 2 bytes, 1deg, unsigned
  static const int lppUnixTime = 133; // 4 bytes, unsigned
  static const int lppGyrometer = 134; // 2 bytes per axis, 0.01 °/s
  static const int lppColour = 135; // 1 byte per RGB Color
  static const int lppGps =
      136; // 3 byte lon/lat 0.0001 °, 3 bytes alt 0.01 meter
  static const int lppSwitch = 142; // 1 byte, 0/1
  static const int lppPolyline =
      240; // 1 byte size, 1 byte delta factor, 3 byte lon/lat 0.0001° * factor, n (size-8) bytes deltas

  static List<Map<String, dynamic>> parseByChannel(Uint8List bytes) {
    final buffer = BufferReader(bytes);
    final Map<int, Map<String, dynamic>> channels = {};
    try {
      while (buffer.remaining >= 2) {
        final channel = buffer.readUInt8();
        final type = buffer.readUInt8();

        // Optional: stop on padding (00 00)
        if (channel == 0 && type == 0) {
          break;
        }

        final channelData = channels.putIfAbsent(
          channel,
          () => {'channel': channel, 'values': <String, dynamic>{}},
        );

        switch (type) {
          case lppDigitalInput:
            _put(channelData, 'digitalInput', buffer.readUInt8());
            break;
          case lppDigitalOutput:
            _put(channelData, 'digitalOutput', buffer.readUInt8());
            break;
          case lppAnalogInput:
            _put(channelData, 'analogInput', buffer.readInt16BE() / 100.0);
            break;
          case lppAnalogOutput:
            _put(channelData, 'analogOutput', buffer.readInt16BE() / 100.0);
            break;
          case lppGenericSensor:
            _put(channelData, 'generic', buffer.readUInt32BE());
            break;
          case lppLuminosity:
            _put(channelData, 'luminosity', buffer.readUInt16BE());
            break;
          case lppPresence:
            _put(channelData, 'presence', buffer.readUInt8() != 0);
            break;
          case lppTemperature:
            _put(channelData, 'temperature', buffer.readInt16BE() / 10.0);
            break;
          case lppRelativeHumidity:
            _put(channelData, 'humidity', buffer.readUInt8() / 2.0);
            break;
          case lppAccelerometer:
            _put(channelData, 'accelerometer', {
              'x': buffer.readInt16BE() / 1000.0,
              'y': buffer.readInt16BE() / 1000.0,
              'z': buffer.readInt16BE() / 1000.0,
            });
            break;
          case lppBarometricPressure:
            _put(channelData, 'pressure', buffer.readUInt16BE() / 10.0);
            break;
          case lppAltitude:
            // MeshCore encodes standalone barometric altitude as LPP type 121.
            _put(channelData, 'altitude', buffer.readInt16BE());
            break;
          case lppVoltage:
            _put(channelData, 'voltage', buffer.readInt16BE() / 100.0);
            break;
          case lppCurrent:
            _put(channelData, 'current', buffer.readInt16BE() / 1000.0);
            break;
          case lppFrequency:
            _put(channelData, 'frequency', buffer.readUInt32BE());
            break;
          case lppPercentage:
            _put(channelData, 'percentage', buffer.readUInt8());
            break;
          case lppConcentration:
            _put(channelData, 'concentration', buffer.readUInt16BE());
            break;
          case lppPower:
            // Whole watts, as the spec says; see [powerFromVoltageCurrent].
            _put(channelData, 'power', buffer.readUInt16BE());
            break;
          case lppDistance:
            _put(channelData, 'distance', buffer.readUInt32BE() / 1000.0);
            break;
          case lppEnergy:
            _put(channelData, 'energy', buffer.readUInt32BE() / 1000.0);
            break;
          case lppDirection:
            _put(channelData, 'direction', buffer.readUInt16BE());
            break;
          case lppUnixTime:
            _put(channelData, 'time', buffer.readUInt32BE());
            break;
          case lppGyrometer:
            _put(channelData, 'gyrometer', {
              'x': buffer.readInt16BE() / 100.0,
              'y': buffer.readInt16BE() / 100.0,
              'z': buffer.readInt16BE() / 100.0,
            });
            break;
          case lppColour:
            _put(channelData, 'colour', {
              'red': buffer.readUInt8(),
              'green': buffer.readUInt8(),
              'blue': buffer.readUInt8(),
            });
            break;
          case lppGps:
            _put(channelData, 'gps', {
              'latitude': buffer.readInt24BE() / 10000.0,
              'longitude': buffer.readInt24BE() / 10000.0,
              'altitude': buffer.readInt24BE() / 100.0,
            });
            break;
          case lppSwitch:
            _put(channelData, 'switch', buffer.readUInt8() != 0);
            break;
          case lppPolyline:
            final size = buffer.readUInt8();
            _put(channelData, 'polyline', {
              'size': size,
              'data': _bytesToHex(_readPolylinePayload(buffer, size)),
            });
            break;
          default:
            // Stop parsing to avoid losing alignment on an unknown LPP type.
            return _sortedChannelValues(channels);
        }
      }

      return _sortedChannelValues(channels);
    } catch (e) {
      // Handle parsing errors, possibly due to malformed data
      appLogger.error('Error parsing Cayenne LPP data: $e');
      // Preserve any fields parsed before the malformed value.
      return _sortedChannelValues(channels);
    }
  }

  /// Cayenne LPP power (type 128) is 1 W per step on the wire (ElectronicCats
  /// CayenneLPP LPP_POWER_MULT = 1), and MeshCore's INA219/INA260 code passes
  /// mW / 1000 to addPower, so a load under 1 W arrives as 0 and no app-side
  /// scaling can bring the fraction back. When the same channel also carries
  /// voltage (0.01 V) and current (0.001 A), their product is a finer reading.
  /// Returns watts, or null when either value is missing.
  static double? powerFromVoltageCurrent(Map<String, dynamic> values) {
    final volts = values['voltage'];
    final amps = values['current'];
    if (volts is! num || amps is! num) return null;
    return volts.toDouble() * amps.toDouble();
  }

  /// Power for display: "412 mW" under 1 W, "1.23 W" from 1 W up.
  static String formatPower(double watts) {
    if (watts.abs() < 1) return '${(watts * 1000).round()} mW';
    return '${watts.toStringAsFixed(2)} W';
  }

  /// True when the whole-watt LPP [reported] power can't be [computed]
  /// truncated (CayenneLPP stores value * 1 cast to an integer), with a
  /// little room for V and I rounding.
  static bool reportedPowerDisagrees(num reported, double computed) {
    const slack = 0.05;
    return computed < reported - slack || computed >= reported + 1 + slack;
  }

  /// Stores [value] under [key] in [channelData]'s values. A type that
  /// repeats in one channel (two temperatures on channel 1, as on the
  /// T1000-E) keeps every value: the second goes under `key_2`, the third
  /// under `key_3`. The plain key holds the first.
  static void _put(Map<String, dynamic> channelData, String key, Object value) {
    final values = channelData['values'] as Map<String, dynamic>;
    var name = key;
    for (var n = 2; values.containsKey(name); n++) {
      name = '${key}_$n';
    }
    values[name] = value;
  }

  static Uint8List _readPolylinePayload(BufferReader buffer, int size) {
    final declaredPayloadSize = size > 0 ? size - 1 : 0;
    final availablePayloadSize = declaredPayloadSize <= buffer.remaining
        ? declaredPayloadSize
        : buffer.remaining;
    return buffer.readBytes(availablePayloadSize);
  }

  static List<Map<String, dynamic>> _sortedChannelValues(
    Map<int, Map<String, dynamic>> channels,
  ) {
    final channelsOut = channels.values.toList();
    channelsOut.sort((a, b) => a['channel'].compareTo(b['channel']));
    return channelsOut;
  }

  static String _bytesToHex(Uint8List bytes) {
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }
}
