/// The message a direct or room message answers.
class MessageReply {
  final String messageId;
  final String senderName;
  final String text;

  const MessageReply({
    required this.messageId,
    required this.senderName,
    required this.text,
  });

  /// Put in front of the sent text, as channel replies do, so clients without
  /// reply support still show who is answered.
  String get wirePrefix => '@[$senderName] ';
}
