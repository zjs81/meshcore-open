import 'dart:convert';

import 'package:crypto/crypto.dart';

/// Splits a message that is too long for one packet in two, and puts received
/// pairs back together. Used for direct messages and channels alike.
///
/// The text is compressed first, then cut:
///
///     1:<payload start><hash>
///     2:<payload rest>
///
/// `<hash>` is the Base64 (4 characters) of the first 3 bytes of the SHA-256
/// of the whole second fragment in UTF-8, including its `2:`.
class MessageFragments {
  static const Duration window = Duration(minutes: 10);
  static const int _maxRemembered = 64;
  static const int _prefixBytes = 2;
  static const int _hashLength = 4;
  // A cut never lands inside a character, so it can leave up to 3 bytes free.
  static const int _maxCutSlack = 3;

  static final RegExp _compressedStart = RegExp(
    r'^1:s:[A-Za-z0-9+/]{90,}={0,2}[A-Za-z0-9+/]{4}$',
  );

  final List<_Fragment> _waiting = [];
  final List<_Joined> _joined = [];

  /// Most payload bytes that always fit in two packets of [packetBytes].
  static int maxPayloadBytes(int packetBytes) =>
      2 * (packetBytes - _prefixBytes) - _hashLength - _maxCutSlack;

  /// The packets for [payload]: itself when it fits in one, else two
  /// fragments. Null when it needs more than two.
  static List<String>? split(String payload, int packetBytes) {
    final length = utf8.encode(payload).length;
    if (length <= packetBytes) return [payload];
    if (length > maxPayloadBytes(packetBytes)) return null;

    final room = packetBytes - _prefixBytes - _hashLength;
    final start = StringBuffer();
    var used = 0;
    for (final rune in payload.runes) {
      final char = String.fromCharCode(rune);
      used += utf8.encode(char).length;
      if (used > room) break;
      start.write(char);
    }
    final second = '2:${payload.substring(start.length)}';
    return ['1:$start${_hash(second)}', second];
  }

  static String _hash(String second) =>
      base64Encode(sha256.convert(utf8.encode(second)).bytes.sublist(0, 3));

  /// Whether [text] is the unreadable start of a SMAZ message. Too long and
  /// too regular to be something a person typed.
  static bool isCompressedStart(String text) => _compressedStart.hasMatch(text);

  /// Takes received [text]. Returns the whole message when it completes one,
  /// or null when [text] should be shown as it is, at least for now.
  JoinedMessage? accept({
    required String conversation,
    required String sender,
    required String text,
    required DateTime timestamp,
    required String messageId,
    DateTime? now,
  }) {
    final isFirst = text.startsWith('1:');
    if (!isFirst && !text.startsWith('2:')) return null;
    if (isFirst && text.length < _prefixBytes + _hashLength) return null;

    final fragment = _Fragment(
      conversation: conversation,
      sender: sender,
      text: text,
      timestamp: timestamp,
      messageId: messageId,
      at: now ?? DateTime.now(),
    );
    final cutoff = fragment.at.subtract(window);
    _waiting.removeWhere((f) => f.at.isBefore(cutoff));
    _joined.removeWhere((j) => j.at.isBefore(cutoff));

    // Copies carry the same time; a new time means a new message, even when
    // this half of it reads the same.
    for (final joined in _joined) {
      if (joined.contains(fragment)) return joined.message(isRepeat: true);
    }

    final hash = isFirst ? text.substring(text.length - _hashLength) : null;
    final matches = [
      for (final other in _waiting)
        if (other.sameSource(fragment) &&
            other.isFirst != isFirst &&
            (isFirst
                ? _hash(other.text) == hash
                : other.text.endsWith(_hash(text))))
          other,
    ];
    final matchedTexts = {for (final match in matches) match.text};
    if (matchedTexts.length == 1) {
      _waiting.removeWhere(
        (f) => f.sameSource(fragment) && matchedTexts.contains(f.text),
      );
      final joined = _Joined(
        first: isFirst ? fragment : matches.last,
        second: isFirst ? matches.last : fragment,
        at: fragment.at,
      );
      _remember(_joined, joined);
      return joined.message(
        replaces: {for (final match in matches) match.messageId},
      );
    }

    if (!_waiting.any((f) => f.isCopyOf(fragment))) {
      _remember(_waiting, fragment);
    }
    return null;
  }

  /// Remembers the two [packets] of a message sent from here, so their echoes
  /// count as repeats of it.
  void rememberSent({
    required String conversation,
    required String sender,
    required List<String> packets,
    required DateTime timestamp,
  }) {
    final now = DateTime.now();
    // Packets carry whole seconds.
    final sentAt = DateTime.fromMillisecondsSinceEpoch(
      timestamp.millisecondsSinceEpoch ~/ 1000 * 1000,
    );
    _Fragment sent(String text) => _Fragment(
      conversation: conversation,
      sender: sender,
      text: text,
      timestamp: sentAt,
      messageId: '',
      at: now,
    );
    _remember(
      _joined,
      _Joined(first: sent(packets[0]), second: sent(packets[1]), at: now),
    );
  }

  void clear() {
    _waiting.clear();
    _joined.clear();
  }

  static void _remember<T>(List<T> list, T entry) {
    list.add(entry);
    if (list.length > _maxRemembered) list.removeAt(0);
  }
}

/// A message put back together from its two fragments.
class JoinedMessage {
  const JoinedMessage({
    required this.payload,
    required this.timestamp,
    required this.replaces,
    required this.isRepeat,
  });

  /// The text as it was before the cut, possibly still compressed.
  final String payload;

  /// The first fragment's time, which is the time of the sender's own copy.
  final DateTime timestamp;

  /// Ids of the messages that showed the fragments until now.
  final Set<String> replaces;

  /// True for another copy of a fragment whose message is already joined.
  final bool isRepeat;
}

class _Fragment {
  const _Fragment({
    required this.conversation,
    required this.sender,
    required this.text,
    required this.timestamp,
    required this.messageId,
    required this.at,
  });

  final String conversation;
  final String sender;
  final String text;
  final DateTime timestamp;
  final String messageId;
  final DateTime at;

  bool get isFirst => text.startsWith('1:');

  bool sameSource(_Fragment other) =>
      conversation == other.conversation && sender == other.sender;

  bool isCopyOf(_Fragment other) =>
      sameSource(other) && text == other.text && timestamp == other.timestamp;
}

class _Joined {
  const _Joined({required this.first, required this.second, required this.at});

  final _Fragment first;
  final _Fragment second;
  final DateTime at;

  /// The second half also counts at the first one's time: after a resend, an
  /// older copy of it may have completed the message.
  bool contains(_Fragment other) =>
      first.isCopyOf(other) ||
      second.sameSource(other) &&
          second.text == other.text &&
          (second.timestamp == other.timestamp ||
              first.timestamp == other.timestamp);

  JoinedMessage message({
    Set<String> replaces = const {},
    bool isRepeat = false,
  }) => JoinedMessage(
    payload:
        first.text.substring(
          MessageFragments._prefixBytes,
          first.text.length - MessageFragments._hashLength,
        ) +
        second.text.substring(MessageFragments._prefixBytes),
    timestamp: first.timestamp,
    replaces: replaces,
    isRepeat: isRepeat,
  );
}
