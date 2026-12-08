import 'dart:typed_data';

import '../models/channel.dart';
import '../models/community.dart';

/// Name and key for a hashtag channel, using the same derivation as
/// Add Channel.
class HashtagChannelSpec {
  final String tag;
  final String name;
  final Uint8List psk;
  final Community? community;

  const HashtagChannelSpec({
    required this.tag,
    required this.name,
    required this.psk,
    required this.community,
  });

  bool get isCommunity => community != null;

  /// [rawTag] may include a leading `#`. Community keys are derived with
  /// [Community.deriveCommunityHashtagPsk]; public keys with
  /// [Channel.derivePskFromHashtag]. The stored name matches Add Channel:
  /// `#tag`, or `Community #tag`.
  static HashtagChannelSpec? fromTag(String rawTag, {Community? community}) {
    var tag = rawTag.trim();
    if (tag.startsWith('#')) tag = tag.substring(1);
    if (tag.isEmpty) return null;
    if (community == null) {
      return HashtagChannelSpec(
        tag: tag,
        name: '#$tag',
        psk: Channel.derivePskFromHashtag(tag),
        community: null,
      );
    }
    return HashtagChannelSpec(
      tag: tag,
      name: '${community.name} #$tag',
      psk: community.deriveCommunityHashtagPsk(tag),
      community: community,
    );
  }
}

/// A channel already on the radio for [spec].
///
/// The key is the scope (public hashtag versus that community's hashtag).
/// An exact name match wins; otherwise a channel with the same key is the
/// same channel under another name, and is returned so a second slot is not
/// created for it.
Channel? findExistingHashtagChannel(
  List<Channel> channels,
  HashtagChannelSpec spec,
) {
  final hex = Channel.formatPskHex(spec.psk);
  Channel? sameKey;
  for (final channel in channels) {
    if (channel.isEmpty || channel.pskHex != hex) continue;
    if (channel.name == spec.name) return channel;
    sameKey ??= channel;
  }
  return sameKey;
}
