import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/community.dart';
import '../theme/mesh_theme.dart';
import '../utils/channel_qr.dart';
import '../utils/share_origin.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/qr_code_display.dart';

/// Whether [channel] can be shared with its own code. Community channels are
/// shared through their community, and everyone can already add Public.
bool canShareChannel(Channel channel, CommunityPskIndex communityIndex) {
  if (channel.storageId == null || channel.name.trim().isEmpty) return false;
  final type = Channel.getChannelType(channel, communityIndex);
  return type == ChannelType.private || type == ChannelType.hashtag;
}

/// Opens the Share channel page. Works without a radio.
Future<void> openShareChannelScreen(BuildContext context, Channel channel) {
  return Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      builder: (_) => ShareChannelScreen(channel: channel),
    ),
  );
}

/// A channel's QR code and link, for joining it on another phone. The code
/// holds the channel's secret.
class ShareChannelScreen extends StatelessWidget {
  final Channel channel;

  const ShareChannelScreen({super.key, required this.channel});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final link = buildChannelQrLink(name: channel.name, psk: channel.psk);

    return Scaffold(
      appBar: AppBar(
        title: AdaptiveAppBarTitle(l10n.shareChannel_title),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 24),
          children: [
            MeshCard(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
              child: Column(
                children: [
                  Text(
                    channel.name,
                    textAlign: TextAlign.center,
                    style: MeshTheme.mono(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: scheme.onSurface,
                    ),
                  ),
                  LayoutBuilder(
                    builder: (context, constraints) => QrCodeDisplay(
                      data: link,
                      // The code sits in a 16px white frame.
                      size: math.min(240, constraints.maxWidth - 32),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                  Text(
                    l10n.shareChannel_scanHint,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            MeshInfoCard(l10n.shareChannel_warning),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _copyLink(context, link),
                    icon: const Icon(Icons.content_copy, size: 18),
                    label: Text(l10n.shareChannel_copyLink),
                  ),
                  Builder(
                    builder: (buttonContext) => FilledButton.icon(
                      onPressed: () => _share(buttonContext, link),
                      icon: const Icon(Icons.share, size: 18),
                      label: Text(l10n.common_share),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copyLink(BuildContext context, String link) async {
    await Clipboard.setData(ClipboardData(text: link));
    if (!context.mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.shareChannel_linkCopied),
    );
  }

  Future<void> _share(BuildContext buttonContext, String link) async {
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: link,
          subject: channel.name,
          sharePositionOrigin: shareOriginOf(buttonContext),
        ),
      );
    } catch (_) {
      if (!buttonContext.mounted) return;
      showDismissibleSnackBar(
        buttonContext,
        content: Text(buttonContext.l10n.shareChannel_shareFailed),
      );
    }
  }
}
