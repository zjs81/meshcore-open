import 'dart:io';

/// The example RAK LTE repeater profile from docs/telemetry_profiles/. The app
/// ships no profiles, so tests import this one like a user would.
String rakLteRepeaterProfileJson() => File(
  'docs/telemetry_profiles/rak-lte-repeater.profile.json',
).readAsStringSync();
