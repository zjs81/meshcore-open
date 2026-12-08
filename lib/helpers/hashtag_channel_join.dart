import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/channel_slots.dart';
import '../helpers/hashtag_channel.dart';
import '../helpers/snack_bar_builder.dart';
import '../helpers/utf8_length_limiter.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/community.dart';
import '../storage/community_store.dart';
import '../utils/radio_guard.dart';

/// The channel a hashtag tap resolved to.
class HashtagJoin {
  final Channel channel;

  /// True when this tap added the channel. False when it was already on the
  /// radio.
  final bool created;

  const HashtagJoin({required this.channel, required this.created});
}

/// Confirms, creates and returns the hashtag channel for [tag], or the
/// channel already on the radio. Returns null when the user cancels or the
/// radio cannot add it.
///
/// [community] set means a community hashtag for that community (the message
/// was in one of its channels). Null means a public hashtag, including taps
/// from a direct message. A newly added channel does not show its own
/// snackbar here: the caller shows it on the channel it opens, so the notice
/// is not left on the screen underneath.
Future<HashtagJoin?> joinHashtagFromMessage(
  BuildContext context, {
  required String tag,
  Community? community,
}) async {
  final spec = HashtagChannelSpec.fromTag(tag, community: community);
  if (spec == null) return null;
  if (!context.mounted) return null;
  if (!ensureRadioConnected(context)) return null;

  final connector = context.read<MeshCoreConnector>();
  final existing = findExistingHashtagChannel(connector.channels, spec);
  if (existing != null) {
    await _rememberCommunityHashtag(connector, spec);
    return HashtagJoin(channel: existing, created: false);
  }

  if (utf8ByteLength(spec.name) > maxRadioNameBytes) {
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.channels_nameTooLong(maxRadioNameBytes)),
    );
    return null;
  }

  final join = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final l10n = dialogContext.l10n;
      return AlertDialog(
        scrollable: true,
        title: Text(l10n.chat_joinHashtagTitle(spec.tag)),
        content: Text(
          spec.community == null
              ? l10n.chat_joinHashtagPublicBody
              : l10n.chat_joinHashtagCommunityBody(spec.community!.name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.chat_joinHashtagAction),
          ),
        ],
      );
    },
  );
  if (join != true || !context.mounted) return null;
  if (!ensureRadioConnected(context)) return null;

  final again = findExistingHashtagChannel(connector.channels, spec);
  if (again != null) {
    await _rememberCommunityHashtag(connector, spec);
    return HashtagJoin(channel: again, created: false);
  }

  final index = resolveFreeChannelSlot(context, connector);
  if (index == null || !context.mounted) return null;

  try {
    await _rememberCommunityHashtag(connector, spec);
    await connector.setChannel(index, spec.name, spec.psk);
  } catch (_) {
    if (context.mounted) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_joinHashtagFailed(spec.tag)),
      );
    }
    return null;
  }
  if (!context.mounted) return null;

  Channel? created;
  for (final channel in connector.channels) {
    if (channel.index == index && !channel.isEmpty) {
      created = channel;
      break;
    }
  }
  if (created == null) {
    if (!connector.isConnected) {
      ensureRadioConnected(context);
    } else {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_joinHashtagFailed(spec.tag)),
      );
    }
    return null;
  }

  return HashtagJoin(channel: created, created: true);
}

Future<void> _rememberCommunityHashtag(
  MeshCoreConnector connector,
  HashtagChannelSpec spec,
) async {
  final community = spec.community;
  if (community == null) return;
  final store = CommunityStore()..setPublicKeyHex = connector.storageKeyHex;
  await store.addHashtagChannel(community.id, spec.tag);
}
