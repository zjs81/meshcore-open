import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/l10n/app_localizations.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/models/message_filter.dart';
import 'package:meshcore_open/services/app_settings_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';
import 'package:meshcore_open/services/message_filter/message_filter_service.dart';
import 'package:meshcore_open/services/message_filter/message_filter_text.dart';
import 'package:meshcore_open/services/notification_service.dart';
import 'package:meshcore_open/services/translation_service.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';

/// Valid Base91 and the right v3 header, but a body that does not decode.
final String _malformedV3 = MCOImageV3Codec.textFromBody(
  Uint8List.fromList([0xFF, 0x00, 0x7A, 0x13]),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('text token recognition', () {
    test('a malformed v3 body is ordinary text', () {
      expect(_malformedV3, startsWith('im3:'));
      expect(tryParseMcoimgTextToken(_malformedV3), isNull);
      expect(isMcoimgTextToken(_malformedV3), isFalse);
    });

    test('valid tokens parse with their decoded image', () {
      final v3 = tryParseMcoimgTextToken(_coffeeV3)!;
      expect(v3.decoded, isA<McoimgRasterResult>());
      final v4 = tryParseMcoimgTextToken(_coffeeV4)!;
      expect(v4.decoded, isA<McoimgVectorResult>());
    });

    test('a second parse of the same token reuses the cached decode', () {
      final first = tryParseMcoimgTextToken(_coffeeV3);
      final second = tryParseMcoimgTextToken(_coffeeV3);
      expect(identical(first, second), isTrue);
      expect(identical(first!.decoded, second!.decoded), isTrue);
    });

    test('oversized text is never decoded as a token', () {
      expect(tryParseMcoimgTextToken('im3:${'A' * 600}'), isNull);
    });
  });

  group('binary payload copy and decode', () {
    test('the copied form of a v3 binary image is the standard token', () {
      final body = MCOImageV3Codec.bodyFromText(_coffeeV3);
      expect(mcoimgTextTokenForBody(McoimgVersion.v3, body), _coffeeV3);
    });

    test('the copied form of a v4 binary image is the standard token', () {
      final token = tryParseMcoimgTextToken(_coffeeV4)!;
      expect(mcoimgTextTokenForBody(McoimgVersion.v4, token.body), _coffeeV4);
    });

    test('an unknown stored format version decodes as unsupported', () {
      final result = decodeMcoimgStoredPayload(
        Uint8List.fromList([0x17, 1, 2, 3]),
      );
      expect(result, isA<McoimgUnsupportedResult>());
      expect((result as McoimgUnsupportedResult).receivedVersion, 7);
    });
  });

  group('message filter', () {
    late MessageFilterService filter;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      PrefsManager.reset();
      await PrefsManager.initialize();
      filter = MessageFilterService();
      await filter.load();
      // A text rule that matches part of the coffee token's Base91.
      await filter.addRule(
        FilterRule(id: MessageFilterService.newRuleId(), pattern: 'AAAA'),
      );
      await filter.addRule(
        FilterRule(
          id: MessageFilterService.newRuleId(),
          pattern: 'Blocked',
          field: FilterRuleField.sender,
          match: FilterRuleMatch.exact,
        ),
      );
    });

    tearDown(() => filter.dispose());

    test('image tokens are structured payloads, malformed ones are not', () {
      expect(MessageFilterText.isStructuredPayload(_coffeeV3), isTrue);
      expect(MessageFilterText.isStructuredPayload(_coffeeV4), isTrue);
      expect(MessageFilterText.isStructuredPayload(_malformedV3), isFalse);
    });

    test('text rules never hide an image token; sender rules do', () {
      expect(
        filter.evaluate(channelId: 'c', sender: 'Ann', text: _coffeeV3),
        isNull,
      );
      expect(
        filter.ruleVerdict(channelId: 'c', sender: 'Ann', text: _coffeeV3),
        isNull,
      );
      expect(
        filter
            .evaluate(channelId: 'c', sender: 'Blocked', text: _coffeeV3)
            ?.reason,
        FilterReason.senderRule,
      );
      expect(
        filter
            .ruleVerdict(channelId: 'c', sender: 'Blocked', text: _coffeeV3)
            ?.reason,
        FilterReason.senderRule,
      );
    });

    test('repeated images are not caught as duplicates or repeated '
        'characters', () {
      for (var i = 0; i < 6; i++) {
        expect(
          filter.evaluate(channelId: 'c', sender: 'Ann', text: _coffeeV4),
          isNull,
        );
      }
    });

    test('senderRuleVerdict applies only sender rules', () {
      expect(filter.senderRuleVerdict(channelId: 'c', sender: 'Ann'), isNull);
      expect(
        filter.senderRuleVerdict(channelId: 'c', sender: 'Blocked')?.reason,
        FilterReason.senderRule,
      );
    });
  });

  test('translation skips image tokens', () async {
    SharedPreferences.setMockInitialValues({});
    PrefsManager.reset();
    await PrefsManager.initialize();
    final settings = AppSettingsService();
    await settings.loadSettings();
    await settings.setComposerTranslationEnabled(true);
    await settings.setTranslationEnabled(true);
    final translation = TranslationService(settings);
    for (final token in [_coffeeV3, _coffeeV4]) {
      expect(
        translation.shouldTranslateOutgoing(
          text: token,
          targetLanguageCode: 'de',
        ),
        isFalse,
      );
      expect(
        translation.canTranslateIncoming(
          text: token,
          isCli: false,
          isOutgoing: false,
        ),
        isFalse,
      );
    }
    expect(
      translation.canTranslateIncoming(
        text: 'hello there',
        isCli: false,
        isOutgoing: false,
      ),
      isTrue,
    );
  });

  test('binary images notify as "Image received"', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(
      NotificationService.formatNotificationText(
        NotificationService.binaryImageText,
        l10n,
      ),
      'Image received',
    );
    expect(
      NotificationService.formatNotificationText(_coffeeV3, l10n),
      'Image received',
    );
  });
}
