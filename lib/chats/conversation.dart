import 'dart:async';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../l10n/app_localizations.dart';
import '../models/channel.dart';
import '../models/channel_message.dart';
import '../models/community.dart';
import '../models/contact.dart';
import '../models/message.dart';
import '../services/app_settings_service.dart';
import '../services/mcoimg/mcoimg_message_store.dart';
import 'channel_pin_store.dart';
import 'conversation_preview.dart';

/// One row of the Chats list: a person or room, or a channel.
class Conversation {
  /// Identifies the row across rebuilds.
  final String key;
  final Contact? contact;
  final Channel? channel;
  final ChannelType? channelType;
  final ChannelNotificationMode notificationMode;
  final String name;
  final bool pinned;
  final int unread;

  /// Last visible message on one line; empty when there is none.
  final String preview;

  /// When the last message was sent, as shown.
  final DateTime? time;

  /// When it arrived. The list is ordered by this, because sender clocks can
  /// be far off.
  final DateTime? arrivedAt;

  const Conversation({
    required this.key,
    this.contact,
    this.channel,
    this.channelType,
    this.notificationMode = ChannelNotificationMode.all,
    required this.name,
    this.pinned = false,
    this.unread = 0,
    this.preview = '',
    this.time,
    this.arrivedAt,
  });

  bool get isChannel => channel != null;

  static String contactKey(Contact contact) =>
      'contact:${contact.publicKeyHex}';
  static String channelKey(Channel channel) => 'channel:${channel.index}';
}

/// Pinned first, then the newest message first, then by name.
int compareConversations(Conversation a, Conversation b) {
  if (a.pinned != b.pinned) return a.pinned ? -1 : 1;
  final left = a.arrivedAt;
  final right = b.arrivedAt;
  if (left != null && right != null) {
    final byTime = right.compareTo(left);
    if (byTime != 0) return byTime;
  } else if (left != null || right != null) {
    return left != null ? -1 : 1;
  }
  final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
  return byName != 0 ? byName : a.key.compareTo(b.key);
}

String channelDisplayName(AppLocalizations l10n, Channel channel) =>
    channel.name.isEmpty
    ? l10n.channels_channelIndex(channel.index)
    : channel.name;

/// Name of a room post's author, or the start of their key when the app does
/// not know them.
String roomAuthorName(List<Contact> knownContacts, Message message) {
  final key = message.fourByteRoomContactKey;
  for (final contact in knownContacts) {
    if (key.length < 4 || contact.publicKey.length < 4) continue;
    if (contact.publicKey[0] == key[0] &&
        contact.publicKey[1] == key[1] &&
        contact.publicKey[2] == key[2] &&
        contact.publicKey[3] == key[3]) {
      return contact.displayName;
    }
  }
  return pubKeyToHex(key).toUpperCase();
}

/// Builds the [Conversation] rows. The connector notifies up to 20 times a
/// second on a busy mesh, so a row whose inputs did not change is returned as
/// the same object and its text is not worked out again.
class ConversationSource {
  final Map<String, (List<Object?>, Conversation)> _cache = {};

  /// Call when something outside the rows' own inputs changed: the language
  /// or the list of communities.
  void clear() => _cache.clear();

  /// Every channel, and every person and room with messages, unsorted. A
  /// running sync does not take away the rows it has yet to reach.
  List<Conversation> build({
    required MeshCoreConnector connector,
    required AppLocalizations l10n,
    required List<Contact> contacts,
    required CommunityPskIndex communityIndex,
    required AppSettingsService settings,
    McoimgMessageStore? images,
  }) {
    final pins = ChannelPinStore(connector.storageKeyHex).load();
    final rows = <Conversation>[
      for (final channel in connector.channelsDuringSync)
        _channel(
          connector,
          l10n,
          channel,
          communityIndex,
          settings.getChannelNotificationMode(channel.muteKey),
          pins.contains(channel.storageId),
          images,
        ),
    ];
    for (final contact in contacts) {
      final row = _contact(connector, l10n, contact, contacts);
      if (row != null) rows.add(row);
    }
    if (_cache.length > rows.length + 50) {
      final keys = {for (final row in rows) row.key};
      _cache.removeWhere((key, _) => !keys.contains(key));
    }
    return rows;
  }

  Conversation _cached(
    String key,
    List<Object?> inputs,
    Conversation Function() create,
  ) {
    final cached = _cache[key];
    if (cached != null && _same(cached.$1, inputs)) return cached.$2;
    final row = create();
    _cache[key] = (inputs, row);
    return row;
  }

  static bool _same(List<Object?> a, List<Object?> b) {
    for (var i = 0; i < a.length; i++) {
      final x = a[i];
      final y = b[i];
      // Contacts compare equal by key alone, so a renamed one needs identity.
      if (!identical(x, y) && !(x is num && x == y)) return false;
    }
    return true;
  }

  Conversation? _contact(
    MeshCoreConnector connector,
    AppLocalizations l10n,
    Contact contact,
    List<Contact> contacts,
  ) {
    if (contact.type == advTypeRepeater) return null;
    final last = _lastVisible(connector.getMessages(contact));
    if (last == null) return null;
    final unread = connector.getUnreadCountForContact(contact);
    final isRoom = contact.type == advTypeRoom;
    return _cached(
      Conversation.contactKey(contact),
      // A room post can name its author once that contact was added, and a
      // custom name updates Contact.customNames without replacing Contact.
      [
        contact,
        Contact.customNames,
        last,
        unread,
        isRoom ? contacts.length : 0,
      ],
      () => Conversation(
        key: Conversation.contactKey(contact),
        contact: contact,
        name: contact.displayName,
        pinned: contact.isFavorite,
        unread: unread,
        preview: _from(
          l10n,
          last.isOutgoing
              ? l10n.notification_you
              : isRoom && last.fourByteRoomContactKey.isNotEmpty
              ? roomAuthorName([
                  ...contacts,
                  ...connector.discoveredContacts,
                ], last)
              : null,
          messagePreviewText(l10n, last),
        ),
        time: _shownTime(last.timestamp, last.receivedAt),
        arrivedAt: last.receivedAt,
      ),
    );
  }

  static Message? _lastVisible(List<Message> messages) {
    for (var i = messages.length - 1; i >= 0; i--) {
      if (!messages[i].isCli) return messages[i];
    }
    return null;
  }

  Conversation _channel(
    MeshCoreConnector connector,
    AppLocalizations l10n,
    Channel channel,
    CommunityPskIndex communityIndex,
    ChannelNotificationMode mode,
    bool pinned,
    McoimgMessageStore? images,
  ) {
    // Messages the filter hides never become the preview.
    final text = connector.latestVisibleChannelMessage(channel);
    final image = _latestImage(connector, channel, images);
    final unread = connector.getUnreadCountForChannel(channel);
    return _cached(
      Conversation.channelKey(channel),
      [channel, text, image, unread, mode, pinned],
      () => _buildChannel(
        l10n,
        channel,
        Channel.getChannelType(channel, communityIndex),
        mode,
        pinned,
        unread,
        text,
        image,
      ),
    );
  }

  Conversation _buildChannel(
    AppLocalizations l10n,
    Channel channel,
    ChannelType type,
    ChannelNotificationMode mode,
    bool pinned,
    int unread,
    ChannelMessage? text,
    McoimgStoredMessage? image,
  ) {
    var preview = '';
    DateTime? time;
    DateTime? arrivedAt;
    if (image != null &&
        (text == null || image.receivedAt.isAfter(text.receivedAt))) {
      preview = _from(
        l10n,
        image.isOutgoing ? l10n.notification_you : image.senderName,
        l10n.mcoimg_imagePreview,
      );
      time = _shownTime(image.timestamp, image.receivedAt);
      arrivedAt = image.receivedAt;
    } else if (text != null) {
      preview = _from(
        l10n,
        text.isOutgoing ? l10n.notification_you : text.senderName,
        channelMessagePreviewText(l10n, text),
      );
      time = _shownTime(text.timestamp, text.receivedAt);
      arrivedAt = text.receivedAt;
    }
    return Conversation(
      key: Conversation.channelKey(channel),
      channel: channel,
      channelType: type,
      notificationMode: mode,
      name: channelDisplayName(l10n, channel),
      pinned: pinned,
      unread: unread,
      preview: preview,
      time: time,
      arrivedAt: arrivedAt,
    );
  }

  /// Newest MCOimg image of [channel] that the message filter does not hide.
  static McoimgStoredMessage? _latestImage(
    MeshCoreConnector connector,
    Channel channel,
    McoimgMessageStore? images,
  ) {
    final channelId = channel.storageId;
    if (images == null || channelId == null) return null;
    unawaited(images.ensureChannelLoaded(channelId));
    return images.latestForChannel(
      channelId,
      isHidden: (m) =>
          !m.isOutgoing &&
          connector.isMcoimgImageHidden(channel.index, m.senderName),
    );
  }

  static String _from(AppLocalizations l10n, String? sender, String text) =>
      sender == null || sender.isEmpty || text.isEmpty
      ? text
      : l10n.chats_previewFrom(sender, text);

  /// A sender clock that runs ahead must not show a time still to come.
  static DateTime _shownTime(DateTime sentAt, DateTime arrivedAt) =>
      sentAt.isAfter(arrivedAt) ? arrivedAt : sentAt;
}
