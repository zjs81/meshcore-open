import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';

import '../../helpers/snack_bar_builder.dart';
import '../../l10n/l10n.dart';
import '../../models/mcoimg/mcoimg_message.dart';
import '../../utils/platform_info.dart';
import '../../utils/share_origin.dart';
import 'mcoimg_renderer.dart';

/// Saves [result] as a PNG, the same way received images are saved: a save
/// dialog on desktop, the share sheet elsewhere. Shows a snackbar when the
/// PNG could not be made or saved.
Future<void> saveMcoimgPng(
  BuildContext context,
  McoimgDecodeResult result,
) async {
  final l10n = context.l10n;
  final origin = shareOriginOf(context);
  final png = await McoimgRender.renderPng(result);
  final saved = png != null && await _savePng(png, origin);
  if (saved || !context.mounted) return;
  showDismissibleSnackBar(
    context,
    content: Text(l10n.receivedImage_saveFailed),
  );
}

Future<bool> _savePng(Uint8List png, Rect? origin) async {
  final name = 'mcoimg-${DateTime.now().millisecondsSinceEpoch}.png';
  final file = XFile.fromData(png, mimeType: 'image/png', name: name);
  try {
    if (PlatformInfo.isDesktop) {
      final location = await getSaveLocation(
        suggestedName: name,
        acceptedTypeGroups: const [
          XTypeGroup(label: 'PNG', extensions: ['png']),
        ],
      );
      if (location != null) await file.saveTo(location.path);
      return true;
    }
    final share = await SharePlus.instance.share(
      ShareParams(
        files: [file],
        fileNameOverrides: [name],
        sharePositionOrigin: origin,
      ),
    );
    return share.status != ShareResultStatus.unavailable;
  } catch (e) {
    debugPrint('MCOimg PNG save failed: $e');
    return false;
  }
}
