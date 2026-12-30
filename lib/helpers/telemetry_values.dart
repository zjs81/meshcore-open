import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'cayenne_lpp.dart';
import '../utils/battery_utils.dart';

/// One reading in a telemetry reply: its channel and its key in the parsed
/// values. The second value of a type in a channel has its own key
/// (`temperature_2`, see `CayenneLpp.parseByChannel`), so two temperatures
/// are two readings and never one line.
typedef TelemetryKey = ({int channel, String key});

final RegExp _repeatSuffix = RegExp(r'_(\d+)$');

/// `temperature` for `temperature_2`.
String telemetryBaseKey(String key) => key.replaceFirst(_repeatSuffix, '');

/// Channel 1 is the node itself. A temperature there is taken for the MCU's
/// only when it is the channel's one temperature and nothing but the battery
/// and GPS sits beside it. Boards whose own channel-1 sensors add another
/// value (T1000-E light, Wio-E5 humidity and pressure, MeshTracker X1
/// pressure) keep the plain label. A board sensor that reports a
/// temperature alone on channel 1 can't be told from the MCU's.
bool _isMcuTemperature(int channel, String key, Map<String, dynamic> values) {
  if (channel != 1 || key != 'temperature') return false;
  return values.keys.every(
    (k) => k == 'temperature' || k == 'voltage' || k == 'gps',
  );
}

/// Labels and texts for telemetry values, shared by Telemetry, its History
/// page, and Device Info.
class TelemetryFormat {
  final AppLocalizations l10n;
  final bool imperial;
  final String batteryChemistry;
  final MaterialLocalizations? materialLocalizations;

  const TelemetryFormat({
    required this.l10n,
    required this.imperial,
    required this.batteryChemistry,
    this.materialLocalizations,
  });

  bool isBattery(int channel, String key) => channel == 1 && key == 'voltage';

  String label(int channel, String key, Map<String, dynamic> values) {
    final base = telemetryBaseKey(key);
    final String text;
    if (_isMcuTemperature(channel, key, values)) {
      text = l10n.telemetry_mcuTemperatureLabel;
    } else if (isBattery(channel, key)) {
      text = l10n.telemetry_batteryLabel;
    } else {
      text = _baseLabel(base);
    }
    // "Temperature 2" for `temperature_2`.
    final repeat = _repeatSuffix.firstMatch(key)?.group(1);
    return repeat == null
        ? text
        : l10n.telemetry_repeatedLabel(text, int.parse(repeat));
  }

  String _baseLabel(String base) => switch (base) {
    'digitalInput' => l10n.telemetry_digitalInputLabel,
    'digitalOutput' => l10n.telemetry_digitalOutputLabel,
    'analogInput' => l10n.telemetry_analogInputLabel,
    'analogOutput' => l10n.telemetry_analogOutputLabel,
    'generic' => l10n.telemetry_genericLabel,
    'luminosity' => l10n.telemetry_luminosityLabel,
    'presence' => l10n.telemetry_presenceLabel,
    'temperature' => l10n.telemetry_temperatureLabel,
    'humidity' => l10n.telemetry_humidityLabel,
    'accelerometer' => l10n.telemetry_accelerometerLabel,
    'pressure' => l10n.telemetry_pressureLabel,
    'altitude' => l10n.telemetry_altitudeLabel,
    'voltage' => l10n.telemetry_voltageLabel,
    'current' => l10n.telemetry_currentLabel,
    'frequency' => l10n.telemetry_frequencyLabel,
    'percentage' => l10n.telemetry_percentageLabel,
    'concentration' => l10n.telemetry_concentrationLabel,
    'power' => l10n.telemetry_powerLabel,
    'distance' => l10n.telemetry_distanceLabel,
    'energy' => l10n.telemetry_energyLabel,
    'direction' => l10n.telemetry_directionLabel,
    'time' => l10n.telemetry_timeLabel,
    'gyrometer' => l10n.telemetry_gyrometerLabel,
    'colour' => l10n.telemetry_colourLabel,
    'gps' => l10n.telemetry_gpsLabel,
    'switch' => l10n.telemetry_switchLabel,
    'polyline' => l10n.telemetry_polylineLabel,
    _ => base,
  };

  /// The value as shown in a cell. A channel-1 voltage is the battery: its
  /// percent from [batteryMillivolts] (the node's last known reading) or the
  /// value itself.
  String value(
    int channel,
    String key,
    Object? value, {
    int? batteryMillivolts,
    Map<String, dynamic> channelValues = const {},
  }) {
    if (isBattery(channel, key)) {
      final millivolts =
          batteryMillivolts ?? (value is num ? (value * 1000).round() : null);
      if (millivolts == null) return l10n.common_notAvailable;
      final percent = estimateBatteryPercentFromMillivolts(
        millivolts,
        batteryChemistry,
      );
      return l10n.telemetry_batteryValue(
        percent,
        (millivolts / 1000).toStringAsFixed(2),
      );
    }
    final base = telemetryBaseKey(key);
    switch (base) {
      case 'accelerometer':
      case 'gyrometer':
        if (value is Map) {
          return l10n.telemetry_axisValue(
            _plain(value['x']),
            _plain(value['y']),
            _plain(value['z']),
          );
        }
      case 'colour':
        if (value is Map) {
          return l10n.telemetry_colourValue(
            _plain(value['red']),
            _plain(value['green']),
            _plain(value['blue']),
          );
        }
      case 'polyline':
        if (value is Map) {
          return value.entries
              .map((entry) => '${entry.key}: ${entry.value}')
              .join(', ');
        }
      case 'time':
        if (value is num && value > 0) return _timeText(value);
      case 'gps':
        if (value is Map) return _gpsText(value);
      case 'power':
        // LPP power is whole watts; V×I on the same channel is the real
        // reading, so it is the value shown.
        final computed = key == 'power'
            ? CayenneLpp.powerFromVoltageCurrent(channelValues)
            : null;
        if (computed != null) {
          final shown = CayenneLpp.formatPower(computed);
          return value is num &&
                  CayenneLpp.reportedPowerDisagrees(value, computed)
              ? l10n.telemetry_powerReportedDiffers(shown, _plain(value))
              : shown;
        }
        return l10n.telemetry_powerValue(_plain(value));
    }
    final number = chartNumber(key, value);
    if (number != null) return numberText(key, number);
    return _plain(value);
  }

  /// Latitude, longitude and altitude, or the raw value when it isn't a fix.
  String _gpsText(Map<dynamic, dynamic> gps) {
    final latitude = gps['latitude'];
    final longitude = gps['longitude'];
    final altitude = gps['altitude'];
    if (latitude is! num || longitude is! num) return gps.toString();
    return [
      latitude.toStringAsFixed(5),
      longitude.toStringAsFixed(5),
      if (altitude is num)
        imperial
            ? l10n.telemetry_altitudeValueFeet(
                (altitude * 3.28084).toStringAsFixed(1),
              )
            : l10n.telemetry_altitudeValue(altitude.toStringAsFixed(1)),
    ].join(', ');
  }

  /// The value as a number for a chart, in the unit it is shown in
  /// (°F and feet in imperial, power as V×I when the channel has both), or
  /// null when it can't be drawn as a line.
  double? chartNumber(
    String key,
    Object? value, {
    Map<String, dynamic> channelValues = const {},
  }) {
    if (key == 'power') {
      final computed = CayenneLpp.powerFromVoltageCurrent(channelValues);
      if (computed != null) return computed;
    }
    if (value is! num) return null;
    final v = value.toDouble();
    if (!v.isFinite) return null;
    switch (telemetryBaseKey(key)) {
      case 'temperature':
        return imperial ? v * 9 / 5 + 32 : v;
      case 'altitude':
      case 'distance':
        return imperial ? v * 3.28084 : v;
      case 'digitalInput':
      case 'digitalOutput':
      case 'analogInput':
      case 'analogOutput':
      case 'generic':
      case 'luminosity':
      case 'humidity':
      case 'pressure':
      case 'voltage':
      case 'current':
      case 'frequency':
      case 'percentage':
      case 'concentration':
      case 'power':
      case 'energy':
      case 'direction':
        return v;
    }
    return null;
  }

  /// Whether History draws [key] as a line. Not on/off values (digital
  /// input and output), direction (it wraps at 360) or generic, which the
  /// app can't interpret: those are in the table only, with the values that
  /// aren't one number.
  bool hasChart(String key) => !const {
    'digitalInput',
    'digitalOutput',
    'direction',
    'generic',
  }.contains(telemetryBaseKey(key));

  /// A chart number with its unit, as in a cell.
  String numberText(String key, double v) {
    final base = telemetryBaseKey(key);
    switch (base) {
      case 'temperature':
        return '${v.toStringAsFixed(1)}${imperial ? '°F' : '°C'}';
      case 'altitude':
        return imperial
            ? l10n.telemetry_altitudeValueFeet(v.toStringAsFixed(1))
            : l10n.telemetry_altitudeValue(_trim(v));
      case 'distance':
        return imperial
            ? l10n.telemetry_distanceValueFeet(v.toStringAsFixed(1))
            : l10n.telemetry_distanceValue(_trim(v));
      case 'voltage':
        return l10n.telemetry_voltageValue(v.toStringAsFixed(2));
      case 'current':
        return l10n.telemetry_currentValue(v.toStringAsFixed(3));
      case 'humidity':
        return '${_trim(v, digits: 1)}%';
      case 'pressure':
        return l10n.telemetry_pressureValue(v.toStringAsFixed(1));
      case 'luminosity':
        return l10n.telemetry_luminosityValue(_trim(v));
      case 'frequency':
        return l10n.telemetry_frequencyValue(_trim(v));
      case 'percentage':
        return l10n.telemetry_percentageValue(_trim(v));
      case 'concentration':
        return l10n.telemetry_concentrationValue(_trim(v));
      case 'power':
        // Whole watts as the sensor sends them, else V×I.
        return v >= 1 && v == v.truncateToDouble()
            ? l10n.telemetry_powerValue(_trim(v))
            : CayenneLpp.formatPower(v);
      case 'energy':
        return l10n.telemetry_energyValue(_trim(v, digits: 3));
      case 'direction':
        return l10n.telemetry_directionValue(_trim(v));
      case 'analogInput':
      case 'analogOutput':
        return l10n.telemetry_analogValue(_trim(v));
    }
    return _trim(v);
  }

  /// Up to [digits] decimals, without trailing zeros.
  static String _trim(double v, {int digits = 2}) {
    if (v == v.truncateToDouble()) return v.toStringAsFixed(0);
    var text = v.toStringAsFixed(digits);
    while (text.endsWith('0')) {
      text = text.substring(0, text.length - 1);
    }
    return text.endsWith('.') ? text.substring(0, text.length - 1) : text;
  }

  String _plain(Object? value) {
    if (value == null) return l10n.common_notAvailable;
    if (value is double) return _trim(value);
    return value.toString();
  }

  String _timeText(num seconds) {
    final dateTime = DateTime.fromMillisecondsSinceEpoch(
      seconds.toInt() * 1000,
      isUtc: true,
    ).toLocal();
    final localizations = materialLocalizations;
    if (localizations == null) return dateTime.toString();
    final time = localizations.formatTimeOfDay(
      TimeOfDay.fromDateTime(dateTime),
    );
    return '${localizations.formatFullDate(dateTime)} $time';
  }
}
