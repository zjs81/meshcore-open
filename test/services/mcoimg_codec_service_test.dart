import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';

void main() {
  const codec = McoimgCodecService();

  group('token recognition', () {
    test('recognises a whole v3 token', () {
      final token = tryParseMcoimgTextToken(_coffeeV3);
      expect(token, isNotNull);
      expect(token!.version, McoimgVersion.v3);
    });

    test('recognises a whole v4 token', () {
      final token = tryParseMcoimgTextToken(_coffeeV4);
      expect(token, isNotNull);
      expect(token!.version, McoimgVersion.v4);
    });

    test('rejects embedded tokens, captions and surrounding whitespace', () {
      expect(tryParseMcoimgTextToken('look $_coffeeV3'), isNull);
      expect(tryParseMcoimgTextToken('$_coffeeV3 caption'), isNull);
      expect(tryParseMcoimgTextToken(' $_coffeeV3'), isNull);
      expect(tryParseMcoimgTextToken('$_coffeeV3 '), isNull);
      expect(tryParseMcoimgTextToken('hello world'), isNull);
    });

    test('rejects invalid base91 body', () {
      expect(tryParseMcoimgTextToken('im3:!!!!notbase91'), isNull);
    });
  });

  group('coffee fixtures decode to 16x16', () {
    test('v3 raster', () {
      final result = codec.decodeTextToken(_coffeeV3);
      expect(result, isA<McoimgRasterResult>());
      final raster = result as McoimgRasterResult;
      expect(raster.image.width, 16);
      expect(raster.image.height, 16);
    });

    test('v4 vector/mixed', () {
      final result = codec.decodeTextToken(_coffeeV4);
      expect(result, isA<McoimgVectorResult>());
      final vector = result as McoimgVectorResult;
      expect(vector.decoded.document.width, 16);
      expect(vector.decoded.document.height, 16);
    });
  });

  group('budget maths', () {
    test('four-byte name leaves 157 body bytes at the 163 limit', () {
      final budget = mcoimgBinaryBudget(senderName: 'Zach');
      expect(budget.limit, mcoimgEffectiveChannelDataLimit);
      expect(budget.namePrefixBytes, 1);
      expect(budget.senderBytes, 4);
      expect(budget.maxBodyBytes, 157);
    });

    test('multibyte UTF-8 name counts actual bytes', () {
      final budget = mcoimgBinaryBudget(senderName: 'Ünïcödé');
      expect(budget.senderBytes, 11);
      expect(budget.maxBodyBytes, 150);
    });

    test('boundary: budget-1, exact, budget+1', () {
      final budget = mcoimgBinaryBudget(senderName: 'Zach');
      expect(budget.fits(budget.maxBodyBytes - 1), isTrue);
      expect(budget.fits(budget.maxBodyBytes), isTrue);
      expect(budget.fits(budget.maxBodyBytes + 1), isFalse);
      expect(budget.overageFor(budget.maxBodyBytes + 1), 1);
    });
  });

  group('round trip through encode/candidate', () {
    test('v3 raster candidate rescales a decoded image losslessly', () {
      final decoded = codec.decodeTextToken(_coffeeV3) as McoimgRasterResult;
      final body = codec.encodeV3Body(decoded.image);
      final candidate = codec.binaryCandidate(
        version: McoimgVersion.v3,
        body: body,
        senderName: 'Zach',
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      expect(candidate.appPayload, isNotNull);
      expect(candidate.textToken, isNull);
      expect(candidate.preview, isA<McoimgRasterResult>());
      final reDecoded = candidate.preview as McoimgRasterResult;
      expect(reDecoded.image.pixels, decoded.image.pixels);
      expect(reDecoded.image.width, 16);
      expect(reDecoded.image.height, 16);
    });

    test('v3 text candidate produces an im3 token that decodes back', () {
      final decoded = codec.decodeTextToken(_coffeeV3) as McoimgRasterResult;
      final body = codec.encodeV3Body(decoded.image);
      final candidate = codec.textCandidate(
        version: McoimgVersion.v3,
        body: body,
        transport: McoimgTransportKind.directText,
        budgetBytes: 400,
        spreadingFactor: null,
        bandwidthHz: null,
        codingRate: null,
      );
      expect(candidate.textToken, startsWith('im3:'));
      final round = codec.decodeTextToken(candidate.textToken!);
      expect(round, isA<McoimgRasterResult>());
    });

    test('raster can be embedded in a v4 mixed document', () {
      final decoded = codec.decodeTextToken(_coffeeV3) as McoimgRasterResult;
      final document = codec.v4DocumentFromRaster(decoded.image);
      expect(document, isNotNull);
      final body = codec.encodeV4Body(document!);
      final result = codec.decodeBody(
        version: McoimgVersion.v4,
        body: Uint8List.fromList(body),
      );
      expect(result, isA<McoimgVectorResult>());
    });
  });
}
