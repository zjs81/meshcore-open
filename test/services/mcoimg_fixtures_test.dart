import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';

const _codec = McoimgCodecService();

// Issue #739 coffee examples, copied verbatim.
const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';

/// Canonical coffee artwork: master8 profile colour ids, one row per string.
const List<String> _coffeeRows = <String>[
  '0000000010000000',
  '0000010100010000',
  '0000100010100000',
  '0000010100010000',
  '0000000000000000',
  '0022222222222000',
  '0022222222222000',
  '0023333333332220',
  '0023033333332020',
  '0023033333332020',
  '0023033333332020',
  '0023333333332220',
  '0023333333332000',
  '0002222222220000',
  '0111111111111110',
  '0000000000000000',
];

List<int> get _coffeePixels => <int>[
  for (final row in _coffeeRows)
    for (final cell in row.split('')) int.parse(cell),
];

/// Composites a v4 document's background and raster layers into profile
/// colour ids. Fails on vector figures, which the coffee fixture has none of.
List<int> _rasterize(MCOImageV4Document document) {
  final background = document.palette[document.backgroundColor!];
  final pixels = List<int>.filled(document.width * document.height, background);
  for (final figure in document.figures) {
    if (figure is! MCOImageV4RasterLayer) {
      fail('unexpected ${figure.runtimeType} in the coffee fixture');
    }
    for (var y = 0; y < figure.height; y++) {
      for (var x = 0; x < figure.width; x++) {
        final color = figure.pixels[y * figure.width + x];
        if (color == figure.transparentColor) continue;
        final cx = figure.x + x;
        final cy = figure.y + y;
        if (cx < 0 || cy < 0 || cx >= document.width || cy >= document.height) {
          continue;
        }
        pixels[cy * document.width + cx] = color;
      }
    }
  }
  return pixels;
}

String _color(int? local, MCOImageV4Document document) =>
    local == null ? '-' : '${document.palette[local]}';

String _style(MCOImageV4Style style, MCOImageV4Document document) =>
    'f${_color(style.fillColor, document)}'
    ' s${_color(style.strokeColor, document)}'
    ' w${style.strokeWidth}';

String _point(MCOImageV4Point p) => '(${p.x},${p.y})';

/// A palette-independent description of a figure: colours resolve to profile
/// ids, so encode/decode palette reordering does not matter.
String _describe(MCOImageV4Figure figure, MCOImageV4Document document) {
  final style = _style(figure.style, document);
  return switch (figure) {
    MCOImageV4Dot(:final point) => 'dot ${_point(point)} $style',
    MCOImageV4Line(:final start, :final end) =>
      'line ${_point(start)}-${_point(end)} $style',
    MCOImageV4Rect(:final first, :final second, :final third) =>
      'rect ${_point(first)} ${_point(second)} ${_point(third)} $style',
    MCOImageV4Ellipse(:final first, :final second, :final third) =>
      'ellipse ${_point(first)} ${_point(second)} ${_point(third)} $style',
    MCOImageV4Path(:final points, :final closed) =>
      'path${closed ? ' closed' : ''} ${points.map(_point).join(' ')} $style',
    MCOImageV4Wave(:final start, :final end, :final depth, :final closed) =>
      'wave${closed ? ' closed' : ''} ${_point(start)}-${_point(end)} '
          'd$depth $style',
    MCOImageV4Text(
      :final origin,
      :final width,
      :final fontSize,
      :final align,
      :final text,
    ) =>
      'text ${_point(origin)} w$width f$fontSize ${align.name} "$text" $style',
    MCOImageV4RasterLayer(
      :final x,
      :final y,
      :final width,
      :final height,
      :final pixels,
      :final transparentColor,
    ) =>
      'raster ($x,$y) ${width}x$height t$transparentColor ${pixels.join()}',
    MCOImageV4Group(:final figures) =>
      'group[${figures.map((f) => _describe(f, document)).join('; ')}]',
  };
}

/// Encodes [document] through the service and decodes the body back.
MCOImageV4Document _roundTrip(MCOImageV4Document document) {
  final body = _codec.encodeV4Body(document, nonce: 7);
  final result = _codec.decodeBody(version: McoimgVersion.v4, body: body);
  expect(result, isA<McoimgVectorResult>());
  final decoded = (result as McoimgVectorResult).decoded;
  expect(decoded.nonce, 7);
  return decoded.document;
}

void _expectSameFigures(
  MCOImageV4Document original,
  MCOImageV4Document decoded,
) {
  expect(
    decoded.figures.map((f) => _describe(f, decoded)).toList(),
    original.figures.map((f) => _describe(f, original)).toList(),
  );
}

// master16 palette: local 0 = profile 0, 1 = profile 1, ...
const List<int> _palette = <int>[0, 1, 4, 9, 12];
const _ink = MCOImageV4Style(strokeColor: 1);
const _filled = MCOImageV4Style(fillColor: 2, strokeColor: 3, strokeWidth: 2);

MCOImageV4Document _doc(
  List<MCOImageV4Figure> figures, {
  MCOImageV4Mode mode = MCOImageV4Mode.vector,
  int? backgroundColor,
  int width = 64,
  int height = 48,
}) => MCOImageV4Document(
  mode: mode,
  width: width,
  height: height,
  paletteProfile: PaletteProfile.master16,
  palette: _palette,
  backgroundColor: backgroundColor,
  figures: figures,
);

void main() {
  group('coffee fixtures (issue #739)', () {
    test('v3 token decodes to the canonical 16x16 pixels', () {
      final result = _codec.decodeTextToken(_coffeeV3);
      expect(result, isA<McoimgRasterResult>());
      final image = (result as McoimgRasterResult).image;
      expect(image.width, 16);
      expect(image.height, 16);
      expect(image.paletteProfile, PaletteProfile.master8);
      expect(image.transparentColor, isNull);
      expect(image.pixels, _coffeePixels);
    });

    test('v4 token is a mixed document with one raster layer', () {
      final result = _codec.decodeTextToken(_coffeeV4);
      expect(result, isA<McoimgVectorResult>());
      final document = (result as McoimgVectorResult).decoded.document;
      expect(document.mode, MCOImageV4Mode.mixed);
      expect(document.width, 16);
      expect(document.height, 16);
      expect(document.paletteProfile, PaletteProfile.master8);
      expect(document.figures, hasLength(1));
      final layer = document.figures.single as MCOImageV4RasterLayer;
      expect((layer.x, layer.y, layer.width, layer.height), (1, 0, 15, 15));
    });

    test('v4 token renders the same canonical 16x16 pixels as v3', () {
      final result = _codec.decodeTextToken(_coffeeV4) as McoimgVectorResult;
      expect(_rasterize(result.decoded.document), _coffeePixels);
    });

    test('both tokens re-encode to bodies that decode identically', () {
      final v3 =
          (_codec.decodeTextToken(_coffeeV3) as McoimgRasterResult).image;
      final v3Again = _codec.decodeBody(
        version: McoimgVersion.v3,
        body: _codec.encodeV3Body(v3),
      );
      expect((v3Again as McoimgRasterResult).image.pixels, _coffeePixels);

      final v4 = (_codec.decodeTextToken(_coffeeV4) as McoimgVectorResult)
          .decoded
          .document;
      expect(_rasterize(_roundTrip(v4)), _coffeePixels);
    });
  });

  group('v4 figure round trips', () {
    final cases = <String, List<MCOImageV4Figure>>{
      'dot': const <MCOImageV4Figure>[
        MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
      ],
      'line': const <MCOImageV4Figure>[
        MCOImageV4Line(
          start: MCOImageV4Point(1, 2),
          end: MCOImageV4Point(50, 40),
          style: _ink,
        ),
        MCOImageV4Line(
          start: MCOImageV4Point(5, 10),
          end: MCOImageV4Point(5, 30),
          style: _filled,
        ),
      ],
      'rect': const <MCOImageV4Figure>[
        MCOImageV4Rect(
          first: MCOImageV4Point(4, 4),
          second: MCOImageV4Point(30, 4),
          third: MCOImageV4Point(4, 20),
          style: _filled,
        ),
        MCOImageV4Rect(
          first: MCOImageV4Point(10, 10),
          second: MCOImageV4Point(20, 15),
          third: MCOImageV4Point(15, 25),
          style: _ink,
        ),
      ],
      'ellipse': const <MCOImageV4Figure>[
        MCOImageV4Ellipse(
          first: MCOImageV4Point(8, 8),
          second: MCOImageV4Point(40, 8),
          third: MCOImageV4Point(8, 30),
          style: _filled,
        ),
        MCOImageV4Ellipse(
          first: MCOImageV4Point(30, 20),
          second: MCOImageV4Point(45, 28),
          third: MCOImageV4Point(25, 33),
          style: _ink,
        ),
      ],
      'open path': <MCOImageV4Figure>[
        MCOImageV4Path(
          points: const <MCOImageV4Point>[
            MCOImageV4Point(0, 0),
            MCOImageV4Point(10, 3),
            MCOImageV4Point(20, 40),
            MCOImageV4Point(63, 47),
          ],
          closed: false,
          style: _ink,
        ),
      ],
      'closed path': <MCOImageV4Figure>[
        MCOImageV4Path(
          points: const <MCOImageV4Point>[
            MCOImageV4Point(10, 10),
            MCOImageV4Point(20, 10),
            MCOImageV4Point(20, 20),
            MCOImageV4Point(10, 20),
          ],
          closed: true,
          style: _filled,
        ),
      ],
      'wave': const <MCOImageV4Figure>[
        MCOImageV4Wave(
          start: MCOImageV4Point(2, 30),
          end: MCOImageV4Point(60, 30),
          depth: 6,
          closed: false,
          style: _ink,
        ),
        MCOImageV4Wave(
          start: MCOImageV4Point(5, 5),
          end: MCOImageV4Point(25, 15),
          depth: -3,
          closed: true,
          style: _filled,
        ),
      ],
      'group': <MCOImageV4Figure>[
        MCOImageV4Group(
          figures: <MCOImageV4Figure>[
            const MCOImageV4Dot(point: MCOImageV4Point(1, 1), style: _ink),
            const MCOImageV4Line(
              start: MCOImageV4Point(2, 2),
              end: MCOImageV4Point(9, 2),
              style: _ink,
            ),
            MCOImageV4Group(
              figures: const <MCOImageV4Figure>[
                MCOImageV4Dot(point: MCOImageV4Point(5, 5), style: _ink),
                MCOImageV4Dot(point: MCOImageV4Point(6, 5), style: _ink),
              ],
            ),
          ],
        ),
      ],
      'repeat': const <MCOImageV4Figure>[
        MCOImageV4Rect(
          first: MCOImageV4Point(2, 2),
          second: MCOImageV4Point(8, 2),
          third: MCOImageV4Point(2, 8),
          style: _filled,
        ),
        MCOImageV4Rect(
          first: MCOImageV4Point(12, 2),
          second: MCOImageV4Point(18, 2),
          third: MCOImageV4Point(12, 8),
          style: _filled,
        ),
        MCOImageV4Rect(
          first: MCOImageV4Point(22, 2),
          second: MCOImageV4Point(28, 2),
          third: MCOImageV4Point(22, 8),
          style: _filled,
        ),
        MCOImageV4Rect(
          first: MCOImageV4Point(32, 2),
          second: MCOImageV4Point(38, 2),
          third: MCOImageV4Point(32, 8),
          style: _filled,
        ),
      ],
      'repeat with colour changes': <MCOImageV4Figure>[
        for (var i = 0; i < 6; i++)
          MCOImageV4Dot(
            point: MCOImageV4Point(4 + i * 3, 9),
            style: MCOImageV4Style(strokeColor: i.isEven ? 1 : 4),
          ),
      ],
      'dot run': <MCOImageV4Figure>[
        for (var i = 0; i < 12; i++)
          MCOImageV4Dot(
            point: MCOImageV4Point(i * 5, (i * 7) % 48),
            style: _ink,
          ),
      ],
      'text (MCOtxt)': const <MCOImageV4Figure>[
        MCOImageV4Text(
          origin: MCOImageV4Point(2, 3),
          fontSize: 8,
          align: MCOImageV4TextAlign.left,
          text: 'Coffee at the hut?',
          style: _ink,
        ),
        MCOImageV4Text(
          origin: MCOImageV4Point(4, 20),
          width: 40,
          fontSize: 6,
          align: MCOImageV4TextAlign.center,
          text: 'Привет, мир!\nline two',
          style: _filled,
        ),
      ],
    };

    for (final entry in cases.entries) {
      test(entry.key, () {
        final original = _doc(entry.value);
        _expectSameFigures(original, _roundTrip(original));
      });
    }

    test('raster layer in a mixed document', () {
      final original = _doc(mode: MCOImageV4Mode.mixed, <MCOImageV4Figure>[
        MCOImageV4RasterLayer(
          x: 3,
          y: 5,
          width: 12,
          height: 7,
          pixels: List<int>.generate(84, (i) => const <int>[0, 1, 4, 9][i % 4]),
          transparentColor: 0,
        ),
        const MCOImageV4Line(
          start: MCOImageV4Point(0, 0),
          end: MCOImageV4Point(63, 47),
          style: _ink,
        ),
      ]);
      final decoded = _roundTrip(original);
      expect(decoded.mode, MCOImageV4Mode.mixed);
      _expectSameFigures(original, decoded);
    });

    test('background colour', () {
      final original = _doc(backgroundColor: 3, const <MCOImageV4Figure>[
        MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
      ]);
      final decoded = _roundTrip(original);
      expect(decoded.palette[decoded.backgroundColor!], 9);
      _expectSameFigures(original, decoded);
    });

    test('transparent background', () {
      final original = _doc(const <MCOImageV4Figure>[
        MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
      ]);
      final decoded = _roundTrip(original);
      expect(decoded.backgroundColor, isNull);
    });

    test('non-square and large canvases', () {
      for (final (width, height) in const <(int, int)>[
        (16, 16),
        (20, 30),
        (40, 64),
        (256, 256),
        (200, 90),
      ]) {
        final original = _doc(width: width, height: height, <MCOImageV4Figure>[
          MCOImageV4Line(
            start: const MCOImageV4Point(0, 0),
            end: MCOImageV4Point(width - 1, height - 1),
            style: _ink,
          ),
        ]);
        final decoded = _roundTrip(original);
        expect((decoded.width, decoded.height), (width, height));
        _expectSameFigures(original, decoded);
      }
    });

    test('target name and reply timestamp tail', () {
      final document = _doc(const <MCOImageV4Figure>[
        MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
      ]);
      final body = _codec.encodeV4Body(
        document,
        nonce: 1,
        targetName: 'Ålesund',
        replyTimestamp: 0x12345678,
      );
      final result =
          _codec.decodeBody(version: McoimgVersion.v4, body: body)
              as McoimgVectorResult;
      expect(result.decoded.targetName, 'Ålesund');
      expect(result.decoded.replyTimestamp, 0x12345678);
    });
  });

  group('v4 rejects invalid structure', () {
    Uint8List bodyWithMode(int mode) {
      final body = Uint8List.fromList(
        _codec.encodeV4Body(
          _doc(const <MCOImageV4Figure>[
            MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
          ]),
        ),
      );
      // Mode is the low two bits of the first document byte, after the nonce.
      body[1] = (body[1] & ~0x03) | mode;
      return body;
    }

    test('reserved modes 2 and 3 are unsupported, never rendered', () {
      for (final mode in const <int>[2, 3]) {
        final result = _codec.decodeBody(
          version: McoimgVersion.v4,
          body: bodyWithMode(mode),
        );
        expect(result, isA<McoimgUnsupportedResult>(), reason: 'mode $mode');
        expect(result.isRenderable, isFalse);
      }
      expect(
        () => const MCOImageV4Codec().decodeBody(bodyWithMode(3)),
        throwsA(isA<MCOImageUnsupportedFormatException>()),
      );
    });

    test('the encoder refuses reserved modes', () {
      for (final mode in const <MCOImageV4Mode>[
        MCOImageV4Mode.raster,
        MCOImageV4Mode.reserved,
      ]) {
        expect(
          () => _codec.encodeV4Body(
            _doc(mode: mode, const <MCOImageV4Figure>[
              MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
            ]),
          ),
          throwsA(isA<MCOImageCodecException>()),
        );
      }
    });

    test('non-zero padding and trailing bytes are invalid', () {
      final body = _codec.encodeV4Body(
        _doc(const <MCOImageV4Figure>[
          MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
        ]),
      );
      final trailing = Uint8List.fromList(<int>[...body, 0x00, 0x01]);
      expect(
        _codec.decodeBody(version: McoimgVersion.v4, body: trailing),
        isA<McoimgInvalidResult>(),
      );
      expect(
        _codec.decodeBody(
          version: McoimgVersion.v4,
          body: Uint8List.sublistView(body, 0, body.length - 1),
        ),
        isA<McoimgInvalidResult>(),
      );
    });

    test('a mixed document without a raster layer is invalid', () {
      final body = Uint8List.fromList(
        _codec.encodeV4Body(
          _doc(const <MCOImageV4Figure>[
            MCOImageV4Dot(point: MCOImageV4Point(3, 4), style: _ink),
          ]),
        ),
      );
      body[1] = (body[1] & ~0x03) | MCOImageV4Mode.mixed.index;
      expect(
        _codec.decodeBody(version: McoimgVersion.v4, body: body),
        isA<McoimgInvalidResult>(),
      );
    });

    test('v3 rejects an empty or truncated body', () {
      final body = tryParseMcoimgTextToken(_coffeeV3)!.body;
      expect(
        _codec.decodeBody(version: McoimgVersion.v3, body: Uint8List(0)),
        isA<McoimgInvalidResult>(),
      );
      expect(
        () => MCOImageV3Codec().decodeBody(
          Uint8List.sublistView(body, 0, body.length ~/ 2),
        ),
        throwsA(isA<MCOImageCodecException>()),
      );
    });
  });
}
