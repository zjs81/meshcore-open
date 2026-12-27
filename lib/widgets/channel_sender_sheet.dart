import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/channel_sender_contact.dart';
import '../l10n/l10n.dart';
import '../utils/radio_guard.dart';
import 'mesh_ui.dart';

/// What can be done with the sender of a channel message. [context] must
/// outlive the sheet: the chosen action runs on it.
Future<void> showChannelSenderSheet(BuildContext context, String senderName) {
  final canAdd = canAddChannelSender(
    context.read<MeshCoreConnector>(),
    senderName,
  );
  return showMeshSheet<void>(
    context,
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            BottomSheetHeader(title: senderName),
            ListTile(
              leading: const Icon(Icons.chat_bubble_outline),
              title: Text(sheetContext.l10n.chat_messagePrivately),
              onTap: () {
                Navigator.pop(sheetContext);
                unawaited(startPrivateMessageWithSender(context, senderName));
              },
            ),
            if (canAdd)
              ListTile(
                enabled: !sheetContext.radioReadOnly,
                leading: const Icon(Icons.person_add_alt_1),
                title: Text(sheetContext.l10n.discoveredContacts_addContact),
                onTap: () {
                  Navigator.pop(sheetContext);
                  unawaited(addChannelSenderToContacts(context, senderName));
                },
              ),
          ],
        ),
      ),
    ),
  );
}

/// Makes the avatar at the start of [child] (a message row) tappable. The
/// target is laid over the row, at least 48x48, so nothing moves; long
/// presses and swipes still reach the bubble under it.
class ChannelSenderTapArea extends StatelessWidget {
  final String senderName;
  final double avatarSize;

  /// The avatar sits at the bottom of the row instead of the top.
  final bool alignBottom;

  /// Null leaves the row as it is.
  final VoidCallback? onTap;
  final Widget child;

  const ChannelSenderTapArea({
    super.key,
    required this.senderName,
    required this.avatarSize,
    required this.onTap,
    required this.child,
    this.alignBottom = false,
  });

  @override
  Widget build(BuildContext context) {
    final onTap = this.onTap;
    final size = math.max(kMinInteractiveDimension, avatarSize);
    return Stack(
      children: [
        child,
        if (onTap != null)
          PositionedDirectional(
            start: 0,
            top: alignBottom ? null : 0,
            bottom: alignBottom ? 0 : null,
            width: size,
            height: size,
            child: Semantics(
              container: true,
              button: true,
              label: context.l10n.channelSender_options(senderName),
              onTap: onTap,
              child: _TapRegion(onTap: onTap),
            ),
          ),
      ],
    );
  }
}

/// The sender's name in a bubble, opening the same sheet as the avatar.
class ChannelSenderName extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget child;

  const ChannelSenderName({
    super.key,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => _TapRegion(onTap: onTap, child: child);
}

class _TapRegion extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget? child;

  const _TapRegion({required this.onTap, this.child});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: onTap == null ? MouseCursor.defer : SystemMouseCursors.click,
      opaque: false,
      hitTestBehavior: HitTestBehavior.translucent,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        excludeFromSemantics: true,
        onTap: onTap,
        child: child,
      ),
    );
  }
}
