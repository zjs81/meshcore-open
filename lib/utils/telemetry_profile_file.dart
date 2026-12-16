import 'dart:convert';
import 'dart:ui' show Rect;

import 'package:file_selector/file_selector.dart';

import '../models/telemetry_label_profile.dart';
import '../services/telemetry_profile_service.dart';
import 'file_save.dart';

const telemetryProfileTypeGroup = XTypeGroup(
  label: 'Telemetry label profiles',
  extensions: ['json'],
  mimeTypes: ['application/json', 'text/plain', 'application/octet-stream'],
  uniformTypeIdentifiers: ['public.json', 'public.plain-text', 'public.data'],
);

/// The profile id plus ".profile.json", as the bundled profiles are named.
String telemetryProfileFileName(TelemetryLabelProfile profile) =>
    '${profile.id}.profile.json';

/// Lets the user pick a .json profile file and imports it. Returns the
/// profile, or null when they cancel. Throws [FormatException] for a file
/// that isn't a valid profile. [pick] replaces the file picker in tests.
Future<TelemetryLabelProfile?> importTelemetryProfileFile(
  TelemetryProfileService service, {
  Future<XFile?> Function()? pick,
}) async {
  final file =
      await (pick ??
          () => openFile(
            acceptedTypeGroups: const [telemetryProfileTypeGroup],
          ))();
  if (file == null) return null;
  final text = utf8.decode(await file.readAsBytes(), allowMalformed: true);
  return service.importJson(text);
}

/// Saves [profile] as a .json file: a save dialog on desktop, a download on
/// web, the share sheet on phones. Returns where it went, or null when the
/// user cancels. [save] replaces [saveTextFile] in tests.
Future<String?> exportTelemetryProfileFile(
  TelemetryProfileService service,
  TelemetryLabelProfile profile, {
  Rect? sharePositionOrigin,
  Future<String?> Function(String text, String fileName)? save,
}) {
  final text = service.exportJson(profile);
  final fileName = telemetryProfileFileName(profile);
  if (save != null) return save(text, fileName);
  return saveTextFile(
    text,
    fileName: fileName,
    mimeType: 'application/json',
    typeGroup: telemetryProfileTypeGroup,
    subject: profile.name,
    sharePositionOrigin: sharePositionOrigin,
  );
}
