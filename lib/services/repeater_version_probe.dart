import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../models/contact.dart';
import '../utils/app_logger.dart';
import 'repeater_command_service.dart';
import 'telemetry_profile_service.dart';

/// The firmware text of a 'ver' reply: first line, no "> " prompt. Null
/// when the reply is empty or an error.
String? cleanVerReply(String reply) {
  var text = reply.trim();
  if (text.startsWith('>')) text = text.substring(1).trim();
  final line = text.split('\n').first.trim();
  if (line.isEmpty ||
      line.startsWith('Unknown command') ||
      line.startsWith('??')) {
    return null;
  }
  return line;
}

/// Reads a repeater's firmware version with the CLI 'ver' command once per
/// app session (after an admin login) and caches it per contact, so a
/// telemetry label profile can match it.
class RepeaterVersionProbe {
  RepeaterVersionProbe._();

  static final Set<String> _asked = {};

  @visibleForTesting
  static void resetForTesting() => _asked.clear();

  /// Sends 'ver' unless this session already got an answer from [repeater].
  /// Returns the cached version text, or null when nothing was read. A
  /// failed try is forgotten, so the next admin login asks again.
  static Future<String?> probeOnce(
    MeshCoreConnector connector,
    Contact repeater, {
    TelemetryProfileService? profiles,
  }) async {
    final key = repeater.publicKeyHex;
    if (!connector.isConnected || !_asked.add(key)) return null;
    final service = profiles ?? TelemetryProfileService.instance;
    // Tags from 0xC0 keep clear of a CLI screen opened at the same time.
    final commands = RepeaterCommandService(connector, prefixSeed: 0xC0);
    final subscription = connector.receivedFrames.listen((frame) {
      if (frame.isEmpty) return;
      if (frame[0] != respCodeContactMsgRecv &&
          frame[0] != respCodeContactMsgRecvV3) {
        return;
      }
      final parsed = parseContactMessageText(frame);
      if (parsed == null || !_fromRepeater(parsed.senderPrefix, repeater)) {
        return;
      }
      commands.handleResponse(repeater, parsed.text);
    });
    try {
      final reply = await commands.sendCommand(repeater, 'ver', retries: 2);
      final version = cleanVerReply(reply);
      if (version == null) {
        _asked.remove(key);
        return null;
      }
      await service.saveFirmwareVersion(key, version);
      return version;
    } catch (e) {
      _asked.remove(key);
      appLogger.warn('Firmware version of ${repeater.name} not read: $e');
      return null;
    } finally {
      await subscription.cancel();
      commands.dispose();
    }
  }

  static bool _fromRepeater(Uint8List prefix, Contact repeater) {
    final target = repeater.publicKey;
    if (target.length < 6 || prefix.length < 6) return false;
    for (var i = 0; i < 6; i++) {
      if (prefix[i] != target[i]) return false;
    }
    return true;
  }
}

/// Starts [RepeaterVersionProbe.probeOnce] when it is first built. Takes no
/// space; the repeater hub puts it in its list after an admin login.
class RepeaterVersionProbeOnOpen extends StatefulWidget {
  const RepeaterVersionProbeOnOpen({super.key, required this.repeater});

  final Contact repeater;

  @override
  State<RepeaterVersionProbeOnOpen> createState() =>
      _RepeaterVersionProbeOnOpenState();
}

class _RepeaterVersionProbeOnOpenState
    extends State<RepeaterVersionProbeOnOpen> {
  @override
  void initState() {
    super.initState();
    final connector = context.read<MeshCoreConnector>();
    RepeaterVersionProbe.probeOnce(connector, widget.repeater);
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
