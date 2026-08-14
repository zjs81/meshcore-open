import 'package:meshcore_open/models/message.dart';

/// Event emitted by [MeshCoreConnector.contactMessageAdded] when a 1:1 contact
/// message is fully stored, so downstream consumers (e.g. the WebSocket event
/// bridge) can push it without re-decoding raw frames.
class ContactMessageEvent {
  const ContactMessageEvent(this.contactPublicKeyHex, this.message);

  final String contactPublicKeyHex;
  final Message message;
}
