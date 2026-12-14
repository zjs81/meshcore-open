import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/telemetry_label_profile.dart';
import '../storage/prefs_manager.dart';
import '../utils/app_logger.dart';

/// Profiles shipped with the app (assets/telemetry_profiles/).
const List<String> bundledTelemetryProfileAssets = [
  'assets/telemetry_profiles/rak-lte-repeater.profile.json',
];

/// The profile a contact's telemetry is shown with.
///
/// [overrideId] is the contact's manual choice: null means automatic,
/// [TelemetryProfileService.noneId] means no profile, anything else is a
/// profile id. A chosen id that no longer exists falls back to automatic.
/// Automatic picks the first of [profiles] whose firmware regex matches
/// [firmwareVersion] (the cached 'ver' reply).
TelemetryLabelProfile? resolveTelemetryProfile({
  required List<TelemetryLabelProfile> profiles,
  String? overrideId,
  String? firmwareVersion,
}) {
  if (overrideId == TelemetryProfileService.noneId) return null;
  if (overrideId != null) {
    for (final profile in profiles) {
      if (profile.id == overrideId) return profile;
    }
  }
  for (final profile in profiles) {
    if (profile.matchesFirmware(firmwareVersion)) return profile;
  }
  return null;
}

/// Telemetry label profiles: the bundled ones, each contact's manual choice
/// and the firmware version each repeater last reported.
class TelemetryProfileService extends ChangeNotifier {
  TelemetryProfileService._();

  static final TelemetryProfileService instance = TelemetryProfileService._();

  /// A fresh service for tests, so state never leaks between them.
  @visibleForTesting
  factory TelemetryProfileService.forTesting() => TelemetryProfileService._();

  /// Override value meaning "show this contact without a profile".
  static const String noneId = '_none';

  static const String _overridePrefix = 'telemetry_label_profile_';
  static const String _firmwarePrefix = 'telemetry_firmware_version_';

  List<TelemetryLabelProfile> _bundled = const [];
  Future<void>? _loading;

  /// Loads the bundled profiles once; later calls return the same future.
  Future<void> ensureLoaded({AssetBundle? bundle}) =>
      _loading ??= _loadBundled(bundle ?? rootBundle);

  Future<void> _loadBundled(AssetBundle bundle) async {
    final loaded = <TelemetryLabelProfile>[];
    for (final asset in bundledTelemetryProfileAssets) {
      try {
        loaded.add(TelemetryLabelProfile.parse(await bundle.loadString(asset)));
      } catch (e) {
        appLogger.error('Telemetry profile $asset not loaded: $e');
      }
    }
    _bundled = List.unmodifiable(loaded);
    notifyListeners();
  }

  List<TelemetryLabelProfile> get bundled => _bundled;

  /// Every profile a contact can use.
  List<TelemetryLabelProfile> get profiles => _bundled;

  /// The contact's manual choice: null (automatic), [noneId] or a profile id.
  String? overrideFor(String contactKeyHex) =>
      PrefsManager.instance.getString('$_overridePrefix$contactKeyHex');

  Future<void> setOverride(String contactKeyHex, String? profileId) async {
    final prefs = PrefsManager.instance;
    final key = '$_overridePrefix$contactKeyHex';
    if (profileId == null) {
      await prefs.remove(key);
    } else {
      await prefs.setString(key, profileId);
    }
    notifyListeners();
  }

  /// The 'ver' reply last cached for the contact.
  String? firmwareVersionFor(String contactKeyHex) =>
      PrefsManager.instance.getString('$_firmwarePrefix$contactKeyHex');

  Future<void> saveFirmwareVersion(String contactKeyHex, String version) async {
    final trimmed = version.trim();
    if (trimmed.isEmpty || trimmed == firmwareVersionFor(contactKeyHex)) {
      return;
    }
    await PrefsManager.instance.setString(
      '$_firmwarePrefix$contactKeyHex',
      trimmed,
    );
    notifyListeners();
  }

  /// The profile to show [contactKeyHex]'s telemetry with, or null.
  TelemetryLabelProfile? profileFor(String contactKeyHex) =>
      resolveTelemetryProfile(
        profiles: profiles,
        overrideId: overrideFor(contactKeyHex),
        firmwareVersion: firmwareVersionFor(contactKeyHex),
      );

  /// What automatic would pick, whatever the manual choice is.
  TelemetryLabelProfile? automaticProfileFor(String contactKeyHex) =>
      resolveTelemetryProfile(
        profiles: profiles,
        firmwareVersion: firmwareVersionFor(contactKeyHex),
      );
}
