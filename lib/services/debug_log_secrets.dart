import 'dart:convert';
import 'dart:typed_data';

import '../connector/meshcore_protocol.dart';

/// Hides passwords and keys from the Companion Debug Log, which people copy
/// into bug reports.
class DebugLogSecrets {
  /// Repeater CLI commands that carry, or are answered with, a secret.
  static final RegExp _secretCommand = RegExp(
    r'password|prv\.key|secret|pwd',
    caseSensitive: false,
  );

  /// The `XX|` tag a repeater puts before its reply to a tagged command.
  static final RegExp _replyTag = RegExp(r'^[0-9A-Fa-f]{2}\|');

  /// Tags of those commands for each node (key prefix). Replies can be late,
  /// so a tag stays until another command uses it.
  final Map<String, Set<String>> _secretTags = {};

  static String _tagOf(String text) =>
      _replyTag.stringMatch(text)?.toUpperCase() ?? '';

  /// The part of [frame] the log may keep, or null when it holds no secret.
  Uint8List? withoutSecrets(Uint8List frame, {required bool outgoing}) {
    final keep = outgoing ? _keepSent(frame) : _keepReceived(frame);
    if (keep == null || keep >= frame.length) return null;
    return Uint8List.sublistView(frame, 0, keep);
  }

  int? _keepSent(Uint8List frame) {
    switch (frame[0]) {
      case cmdSendLogin: // [cmd][pub_key x32][password]
        return 1 + pubKeySize;
      case cmdSetChannel: // [cmd][idx][name x32][psk x16]
        return 34;
      case cmdImportPrivateKey:
        return 1;
      case cmdSendTxtMsg: // [cmd][type][attempt][time x4][prefix x6][text]
        if (frame.length < 13 || frame[1] != txtTypeCliData) return null;
        final node = pubKeyToHex(Uint8List.sublistView(frame, 7, 13));
        final command = utf8.decode(frame.sublist(13), allowMalformed: true);
        final tag = _tagOf(command);
        if (!_secretCommand.hasMatch(command)) {
          if (tag.isNotEmpty) _secretTags[node]?.remove(tag);
          return null;
        }
        (_secretTags[node] ??= {}).add(tag);
        return 13;
    }
    return null;
  }

  int? _keepReceived(Uint8List frame) {
    switch (frame[0]) {
      case respCodePrivateKey:
        return 1;
      case respCodeChannelInfo: // [code][idx][name x32][psk x16]
        return 34;
      case respCodeContactMsgRecv: // [code][prefix x6][path][type][time x4]
        return _keepReply(frame, 1);
      case respCodeContactMsgRecvV3: // three more bytes after the code
        return _keepReply(frame, 4);
    }
    return null;
  }

  int? _keepReply(Uint8List frame, int prefixAt) {
    final textAt = prefixAt + 12;
    if (frame.length < textAt) return null;
    // Legacy firmware sends the type shifted left by two bits.
    final type = frame[prefixAt + 7];
    if (type != txtTypeCliData && type != txtTypeCliData << 2) return null;
    final node = pubKeyToHex(
      Uint8List.sublistView(frame, prefixAt, prefixAt + 6),
    );
    final secretTags = _secretTags[node] ?? const {};
    final tag = _tagOf(
      utf8.decode(frame.sublist(textAt), allowMalformed: true),
    );
    // Without a tag, the reply could belong to any of them.
    final secret = tag.isEmpty
        ? secretTags.isNotEmpty
        : secretTags.contains(tag);
    return secret ? textAt : null;
  }
}
