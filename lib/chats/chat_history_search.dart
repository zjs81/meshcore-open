import 'dart:async';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/message_search.dart';
import '../l10n/app_localizations.dart';
import '../models/channel.dart';
import '../models/contact.dart';
import '../models/message.dart';
import 'conversation.dart';
import 'conversation_preview.dart';

/// A message found across all chats, with the chat it belongs to.
class ChatHistoryEntry {
  final ChatSearchEntry entry;
  final String chatName;
  final Contact? contact;
  final Channel? channel;

  const ChatHistoryEntry({
    required this.entry,
    required this.chatName,
    this.contact,
    this.channel,
  });
}

/// The full history of every direct, room and channel chat, newest first.
/// Read when a search starts and when the chats change; [matches] then filters
/// it for each query.
class ChatHistorySearch {
  /// Most messages one query returns.
  static const int maxMatches = 300;

  /// Longest stretch of matching before the UI gets a turn.
  static const int _sliceMs = 6;

  final List<ChatHistoryEntry> _entries;

  ChatHistorySearch._(this._entries);

  static Future<ChatHistorySearch> load(
    MeshCoreConnector connector,
    AppLocalizations l10n,
  ) async {
    // By arrival, as the chats are ordered; a row shows the time its bubble
    // shows.
    final entries = <(DateTime, ChatHistoryEntry)>[];
    final contacts = connector.contactsDuringSync;
    final knownContacts = [...contacts, ...connector.discoveredContacts];
    for (final contact in contacts) {
      if (contact.type == advTypeRepeater) continue;
      if (connector.getMessages(contact).isEmpty) continue;
      final isRoom = contact.type == advTypeRoom;
      final authors = <String, String>{};
      String senderOf(Message m) {
        if (m.isOutgoing) return l10n.notification_you;
        if (!isRoom || m.fourByteRoomContactKey.isEmpty) {
          return contact.displayName;
        }
        return authors[pubKeyToHex(m.fourByteRoomContactKey)] ??=
            roomAuthorName(knownContacts, m);
      }

      for (final m in await connector.allMessagesForSearch(
        contact.publicKeyHex,
      )) {
        if (m.isCli) continue;
        entries.add((
          m.receivedAt,
          ChatHistoryEntry(
            chatName: contact.displayName,
            contact: contact,
            entry: ChatSearchEntry(
              id: m.messageId,
              sender: senderOf(m),
              text: readableMessageText(l10n, m.bodyText),
              translatedText: m.translatedText,
              time: m.timestamp,
              matchSender: isRoom,
            ),
          ),
        ));
      }
    }
    for (final channel in connector.channelsDuringSync) {
      final name = channelDisplayName(l10n, channel);
      for (final m in await connector.allChannelMessagesForSearch(
        channel.index,
      )) {
        // Messages the filter caught stay out of search, as in the chat.
        if (m.isFiltered) continue;
        entries.add((
          m.receivedAt,
          ChatHistoryEntry(
            chatName: name,
            channel: channel,
            entry: ChatSearchEntry(
              id: m.messageId,
              sender: m.isOutgoing ? l10n.notification_you : m.senderName,
              text: readableMessageText(l10n, m.text),
              translatedText: m.translatedText,
              time: m.timestamp,
              matchSender: true,
            ),
          ),
        ));
      }
    }
    entries.sort((a, b) => b.$1.compareTo(a.$1));
    return ChatHistorySearch._([for (final (_, entry) in entries) entry]);
  }

  /// Newest matches for [query], up to [maxMatches], or null once [isStale]
  /// says a newer query took over.
  Future<List<ChatHistoryEntry>?> matches(
    String query, {
    required bool Function() isStale,
  }) async {
    final found = <ChatHistoryEntry>[];
    final slice = Stopwatch()..start();
    for (final entry in _entries) {
      if (searchEntryMatches(entry.entry, query)) {
        found.add(entry);
        if (found.length == maxMatches) break;
      }
      if (slice.elapsedMilliseconds < _sliceMs) continue;
      await Future<void>.delayed(Duration.zero);
      if (isStale()) return null;
      slice.reset();
    }
    return found;
  }
}
