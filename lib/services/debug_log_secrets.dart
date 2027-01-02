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

  /// Nodes (key prefix) whose last CLI command was one of those.
  final Set<String> _secretReplyFrom = {};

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
        if (!_secretCommand.hasMatch(command)) {
          _secretReplyFrom.remove(node);
          return null;
        }
        _secretReplyFrom.add(node);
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
    return _secretReplyFrom.contains(node) ? textAt : null;
  }
}
