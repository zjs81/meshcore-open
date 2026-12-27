import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:meshcore_open/connector/meshcore_connector.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/channel_message.dart';
import 'package:meshcore_open/screens/channel_message_path_screen.dart';
import 'package:meshcore_open/services/app_settings_service.dart';

final _l10n = lookupAppLocalizations(const Locale('en'));

/// With the sender's "Al: " and 5 bytes of header, [textBytes] of 135 fill
/// nine 16-byte blocks, so the packet is 149 bytes plus its path.
ChannelMessage _message({
  int textBytes = 135,
  int hops = 13,
  int width = 2,
  bool outgoing = false,
  bool compressed = false,
  String? replyTo,
}) => ChannelMessage(
  senderName: 'Al',
  text: 'x' * textBytes,
  timestamp: DateTime.utc(2026),
  isOutgoing: outgoing,
  isSmazCompressed: compressed,
  pathLength: hops,
  pathHashWidth: width,
  channelIndex: 0,
  replyToMessageId: replyTo == null ? null : 'id',
  replyToSenderName: replyTo,
);

void main() {
  group('isTooLongForRoute', () {
    test('counts the path towards the 173 bytes the radio passes on', () {
      expect(_message(hops: 12).isTooLongForRoute, isFalse);
      expect(_message(hops: 13).isTooLongForRoute, isTrue);
      expect(_message(hops: 13, width: 1).isTooLongForRoute, isFalse);
    });

    test('counts whole encrypted blocks', () {
      expect(_message(hops: 5).isTooLongForRoute, isFalse);
      expect(_message(hops: 5, textBytes: 136).isTooLongForRoute, isTrue);
    });

    test('counts the reply mention that is stored apart from the text', () {
      expect(
        _message(hops: 5, textBytes: 130, replyTo: 'Bo').isTooLongForRoute,
        isTrue,
      );
    });

    test('is false when the packet is not known to be too long', () {
      expect(_message(outgoing: true).isTooLongForRoute, isFalse);
      expect(_message(compressed: true).isTooLongForRoute, isFalse);
      expect(_message(hops: 0, textBytes: 150).isTooLongForRoute, isFalse);
      // Longer than one packet can hold, so it came in two.
      expect(_message(textBytes: 200).isTooLongForRoute, isFalse);
    });
  });

  for (final (name, textBytes, text) in [
    ('a long message', 135, _l10n.channelPath_tooLongForRoute),
    ('a short message', 5, _l10n.channelPath_noHopDetails),
  ]) {
    testWidgets('$name without hops says why', (tester) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => MeshCoreConnector()),
            ChangeNotifierProvider(create: (_) => AppSettingsService()),
          ],
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: ChannelMessagePathScreen(
              message: _message(textBytes: textBytes),
              channelMessage: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(text), findsOneWidget);
    });
  }
}
