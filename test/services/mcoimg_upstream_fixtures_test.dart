// Upstream MCOimg v3 fixture corpus, decoded with our vendored codec.
//
// The fixtures are copied unchanged from the pinned upstream revision; see
// test/fixtures/mcoimg/README.md for their source. Upstream's Dart verifiers
// (docs/mcoimg-js/tests/verify_v3_js_{decoder,encoder}_fixtures.dart) check
// that each body, app payload and text token decodes to the expected image and
// that the text token converts back to the body. This test runs the same
// checks, plus the service decode path. For the encoder fixtures it also
// encodes each input with our Dart encoder: the result must decode to the
// input and, as upstream's docs/mcoimg-js/tests/verify-v3-dart-fixtures.js
// requires of the Dart and JS encoders, be the same winner byte for byte.
// Only the first byte, the random packet nonce, may differ.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';

const String _fixtureDir = 'test/fixtures/mcoimg';

List<Map<String, dynamic>> _load(String name) {
  final document =
      jsonDecode(File('$_fixtureDir/$name').readAsStringSync())
          as Map<String, dynamic>;
  if (document['schema'] != 1) throw StateError('$name: unknown schema');
  return [
    for (final raw in document['fixtures'] as List<dynamic>)
      Map<String, dynamic>.from(raw as Map),
  ];
}

PaletteProfile _profile(String name) =>
    PaletteProfile.values.firstWhere((value) => value.name == name);

int _compressionLevel(String name) => switch (name) {
  'high' => mcoImageCompressionLevelHigh,
  'normal' => mcoImageCompressionLevelNormal,
  'extreme' => mcoImageCompressionLevelExtreme,
  _ => throw ArgumentError('Unknown compression level: $name'),
};

void _expectImage(MCOImage image, Map<String, dynamic> fixture, String via) {
  final name = fixture['name'];
  expect(image.width, fixture['width'], reason: '$name width via $via');
  expect(image.height, fixture['height'], reason: '$name height via $via');
  expect(
    image.paletteProfile,
    _profile(fixture['paletteProfile'] as String),
    reason: '$name profile via $via',
  );
  expect(
    image.transparentColor,
    fixture['transparentColor'],
    reason: '$name transparent colour via $via',
  );
  expect(
    image.pixels,
    List<int>.from(fixture['pixels'] as List),
    reason: '$name pixels via $via',
  );
}

/// Runs upstream's verifier checks for one fixture.
void _verifyDecode(Map<String, dynamic> fixture) {
  final codec = MCOImageV3Codec();
  const service = McoimgCodecService();
  final body = Uint8List.fromList(
    base64Decode(fixture['bodyBase64'] as String),
  );
  final appPayload = Uint8List.fromList(
    base64Decode(fixture['appPayloadBase64'] as String),
  );
  final text = fixture['text'] as String;

  _expectImage(codec.decodeBody(body), fixture, 'body');
  _expectImage(codec.decodeAppPayloadWithoutSender(appPayload), fixture, 'app');
  _expectImage(codec.decodeText(text), fixture, 'text');
  expect(MCOImageV3Codec.bodyFromText(text), body, reason: 'text to body');

  // The same token through the app's decode entry point.
  final result = service.decodeTextToken(text);
  expect(result, isA<McoimgRasterResult>(), reason: '${fixture['name']}');
  _expectImage((result as McoimgRasterResult).image, fixture, 'service');
}

void main() {
  group('upstream v3 decoder fixtures', () {
    final fixtures = _load('v3-js-decoder-fixtures.json');

    test('the corpus is complete', () {
      expect(fixtures, hasLength(39));
      // Every block algorithm the format defines appears at least once.
      expect(
        fixtures.map((fixture) => fixture['algorithm']).toSet(),
        containsAll(<String>[
          for (final algorithm in MCOImageV3BlockAlgorithm.values)
            algorithm == MCOImageV3BlockAlgorithm.bitplanes
                ? 'bitplanes'
                : algorithm.name,
        ]),
      );
    });

    for (final fixture in fixtures) {
      test('${fixture['name']} decodes to the expected image', () {
        _verifyDecode(fixture);
      });
    }
  });

  group('upstream v3 encoder fixtures', () {
    final fixtures = _load('v3-js-encoder-fixtures.json');

    test('the corpus is complete', () {
      expect(fixtures, hasLength(6));
    });

    for (final fixture in fixtures) {
      test('${fixture['name']}: JS encoding decodes to the input', () {
        _verifyDecode(fixture);
      });

      test('${fixture['name']}: our encoding is the same winner', () {
        final codec = MCOImageV3Codec();
        final image = MCOImage(
          width: fixture['width'] as int,
          height: fixture['height'] as int,
          paletteProfile: _profile(fixture['paletteProfile'] as String),
          pixels: List<int>.from(fixture['pixels'] as List),
          transparentColor: fixture['transparentColor'] as int?,
          encodingVersion: MCOImageEncodingVersion.v3,
        );
        final encoded = codec.encode(
          image,
          compressionLevel: _compressionLevel(
            fixture['compressionLevel'] as String,
          ),
        );
        final expected = base64Decode(fixture['bodyBase64'] as String);
        expect(encoded.body.sublist(1), expected.sublist(1));
        _expectImage(codec.decodeBody(encoded.body), fixture, 'Dart encode');
        _expectImage(
          codec.decodeText(MCOImageV3Codec.textFromBody(encoded.body)),
          fixture,
          'Dart encode text',
        );
      });
    }
  });

  // v4 raster layers carry v3 bodies, so the same corpus also checks the v4
  // mixed-mode path, decode budgets included.
  group('upstream v3 fixtures as v4 raster layers', () {
    const service = McoimgCodecService();
    for (final fixture in _load('v3-js-decoder-fixtures.json')) {
      test('${fixture['name']} round-trips as an offset raster layer', () {
        final image = MCOImageV3Codec().decodeBody(
          base64Decode(fixture['bodyBase64'] as String),
        );
        final document = MCOImageV4Document(
          mode: MCOImageV4Mode.mixed,
          width: image.width + 3,
          height: image.height + 2,
          paletteProfile: image.paletteProfile,
          palette: [MCOImagePalette.whiteIndexFor(image.paletteProfile)],
          backgroundColor: 0,
          figures: [
            MCOImageV4RasterLayer(
              x: 2,
              y: 1,
              width: image.width,
              height: image.height,
              pixels: image.pixels,
              transparentColor: image.transparentColor,
            ),
          ],
        );
        final result = service.decodeBody(
          version: McoimgVersion.v4,
          body: service.encodeV4Body(document, nonce: 1),
        );
        expect(result, isA<McoimgVectorResult>());
        final decoded = (result as McoimgVectorResult).decoded.document;
        final layer = decoded.figures.single as MCOImageV4RasterLayer;
        expect((layer.x, layer.y), (2, 1));
        expect((layer.width, layer.height), (image.width, image.height));
        expect(layer.transparentColor, image.transparentColor);
        expect(layer.pixels, image.pixels);
      });
    }
  });
}
