import 'package:flutter/material.dart';

import '../connector/meshcore_connector.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';

/// First channel index the radio can accept a new channel into, or null when
/// every slot is taken or still unconfirmed.
int? findNextAvailableChannelIndex(
  List<Channel> channels,
  int maxChannels,
  Set<int> unconfirmedSlots,
) {
  final usedIndices = {...channels.map((c) => c.index), ...unconfirmedSlots};
  for (var i = 0; i < maxChannels; i++) {
    if (!usedIndices.contains(i)) return i;
  }
  return null;
}

/// Picks a free channel slot at the moment the user commits, or shows why
/// none can be used. Slots are only trusted after a complete channel sync:
/// while syncing, a slot that hasn't been fetched yet looks empty and
/// writing to it would overwrite the channel stored on the radio.
int? resolveFreeChannelSlot(BuildContext context, MeshCoreConnector connector) {
  if (connector.isSyncingChannels || !connector.hasLoadedChannels) {
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.channels_waitForSync),
    );
    return null;
  }
  final index = findNextAvailableChannelIndex(
    connector.channels,
    connector.maxChannels,
    connector.unconfirmedChannelSlots,
  );
  if (index == null) {
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.channels_noFreeSlots),
    );
  }
  return index;
}
