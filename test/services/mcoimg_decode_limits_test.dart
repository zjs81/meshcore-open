import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_palette.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v3_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_codec.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_v4_model.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_codec_service.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';

const _codec = McoimgCodecService();

final _dynamicColors = MCOImageDynamicPalette.indicesFor(
  PaletteProfile.dynamicGlobal64,
);

/// LSB-first bit writer matching the v4 wire bit order.
class _Bits {
  final List<int> _bytes = <int>[];
  int _bit = 0;

  void bits(int value, int count) {
    for (var i = 0; i < count; i++) {
      if (_bit == 0) _bytes.add(0);
      if ((value >> i) & 1 != 0) _bytes[_bytes.length - 1] |= 1 << _bit;
      _bit = (_bit + 1) & 7;
    }
  }

  void bit(bool value) => bits(value ? 1 : 0, 1);

  void compactUint(int value) {
    if (value <= 3) {
      bits(0, 1);
      bits(value, 2);
    } else if (value <= 19) {
      bits(1, 2);
      bits(value - 4, 4);
    } else if (value <= 275) {
      bits(3, 3);
      bits(value - 20, 8);
    } else {
      bits(7, 3);
      var remaining = value;
      do {
        var byte = remaining & 0x7f;
        remaining >>= 7;
        if (remaining != 0) byte |= 0x80;
        bits(byte, 8);
      } while (remaining != 0);
    }
  }

  /// A v4 body: nonce byte, then the bit-packed canonical document.
  Uint8List body() => Uint8List.fromList(<int>[0x2a, ..._bytes]);
}

// A 16x16 master8 canvas: 5-bit coordinates with a margin of 2.
const _coordBits = 5;
const _margin = 2;

_Bits _header({int mode = 0}) => _Bits()
  ..bits(mode, 2) // document mode
  ..bits(PaletteProfile.master8.index, 4)
  ..bits(0, 2) // square dimensions
  ..bits(15, 6) // 16x16
  ..bit(false); // default background

void _dot(_Bits w, int x, int y) => w
  ..bits(4, 4)
  ..bits(x + _margin, _coordBits)
  ..bits(y + _margin, _coordBits);

void _repeatLast(_Bits w) => w
  ..bits(12, 4)
  ..bits(0, _coordBits + 1)
  ..bits(0, _coordBits + 1);

void _repeatColorRun(_Bits w, int count) => w
  ..bits(15, 4)
  ..bits(12, 4)
  ..bit(true) // stroke colour run
  ..bit(true) // short delta
  ..bits(0, 2) // 3-bit deltas
  ..bits(2, 3) // dx = +1
  ..bits(0, 3) // dy = 0
  ..compactUint(count - 2)
  ..bit(false); // no colour changes

void _groupStart(_Bits w, int count) => w
  ..bits(15, 4)
  ..bits(13, 4)
  ..compactUint(count - 1);

/// Groups nested [depth] deep; each holds the inner group plus one repeat of
/// it, so the leaf count doubles per level.
void _doublingGroups(_Bits w, int depth) {
  if (depth == 0) {
    _dot(w, 0, 0);
    return;
  }
  _groupStart(w, 2);
  _doublingGroups(w, depth - 1);
  _repeatLast(w);
}

Uint8List _end(_Bits w) {
  w.bits(0, 4);
  return w.body();
}

McoimgDecodeResult _decodeV4(Uint8List body) =>
    _codec.decodeBody(version: McoimgVersion.v4, body: body);

int _countFigures(List<MCOImageV4Figure> figures) {
  var total = 0;
  for (final figure in figures) {
    total += 1;
    if (figure is MCOImageV4Group) total += _countFigures(figure.figures);
  }
  return total;
}

MCOImageV4RasterLayer _fullLayer(int color) => MCOImageV4RasterLayer(
  x: 0,
  y: 0,
  width: 256,
  height: 256,
  pixels: List<int>.generate(256 * 256, (i) => (i ~/ 256) % 7 == 0 ? 1 : color),
);

MCOImageV4Document _bigMixed(int layers, {int dots = 0}) => MCOImageV4Document(
  mode: MCOImageV4Mode.mixed,
  width: 256,
  height: 256,
  paletteProfile: PaletteProfile.master8,
  palette: const <int>[0, 1, 2, 3],
  figures: <MCOImageV4Figure>[
    for (var i = 0; i < layers; i++) _fullLayer(2 + (i % 2)),
    for (var i = 0; i < dots; i++)
      MCOImageV4Dot(
        point: MCOImageV4Point(i % 256, (i * 7) % 256),
        style: MCOImageV4Style(strokeColor: i.isEven ? 1 : 3),
      ),
  ],
);

void main() {
  group('hand-built payloads are understood', () {
    test('a small repeat colour run decodes to the expected figures', () {
      final w = _header();
      _dot(w, 0, 0);
      _repeatColorRun(w, 10);
      final result = _decodeV4(_end(w));
      expect(result, isA<McoimgVectorResult>());
      final figures = (result as McoimgVectorResult).decoded.document.figures;
      expect(figures, hasLength(11));
      expect(
        (figures.last as MCOImageV4Dot).point,
        const MCOImageV4Point(10, 0),
      );
    });

    test('doubling groups at the maximum depth still decode', () {
      final w = _header();
      _doublingGroups(w, MCOImageV4DecodeLimits.maxGroupDepth);
      final result = _decodeV4(_end(w));
      expect(result, isA<McoimgVectorResult>());
      final figures = (result as McoimgVectorResult).decoded.document.figures;
      // 2^8 leaves plus 2^8 - 1 group nodes.
      expect(_countFigures(figures), 511);
    });
  });

  group('decode bombs are rejected quickly', () {
    test('repeat colour run with a huge count', () {
      final w = _header();
      _dot(w, 0, 0);
      _repeatColorRun(w, (1 << 34) + 5);
      final body = _end(w);
      expect(body.length, lessThan(16));
      final watch = Stopwatch()..start();
      final result = _decodeV4(body);
      expect(result, isA<McoimgInvalidResult>());
      expect(
        (result as McoimgInvalidResult).message,
        contains('decode budget'),
      );
      expect(watch.elapsed, lessThan(const Duration(seconds: 1)));
    }, timeout: const Timeout(Duration(seconds: 20)));

    test('repeat colour run of a large count inside a group', () {
      final w = _header();
      _groupStart(w, (1 << 30) + 1);
      _dot(w, 0, 0);
      _repeatColorRun(w, 1 << 30);
      final result = _decodeV4(_end(w));
      expect(result, isA<McoimgInvalidResult>());
      expect(
        (result as McoimgInvalidResult).message,
        contains('decode budget'),
      );
    }, timeout: const Timeout(Duration(seconds: 20)));

    test('groups nested past the depth limit', () {
      final w = _header();
      _doublingGroups(w, MCOImageV4DecodeLimits.maxGroupDepth + 1);
      final result = _decodeV4(_end(w));
      expect(result, isA<McoimgInvalidResult>());
      expect((result as McoimgInvalidResult).message, contains('nested'));
    }, timeout: const Timeout(Duration(seconds: 20)));

    test('repeated deep groups exceed the figure budget', () {
      final w = _header();
      _doublingGroups(w, MCOImageV4DecodeLimits.maxGroupDepth);
      for (var i = 0; i < 64; i++) {
        _repeatLast(w);
      }
      final body = _end(w);
      expect(body.length, lessThan(200));
      final watch = Stopwatch()..start();
      final result = _decodeV4(body);
      expect(result, isA<McoimgInvalidResult>());
      expect(
        (result as McoimgInvalidResult).message,
        contains('decode budget'),
      );
      expect(watch.elapsed, lessThan(const Duration(seconds: 2)));
    }, timeout: const Timeout(Duration(seconds: 20)));

    test('long paths repeated past the point budget', () {
      // One 300-point path, then repeats: 300 * 300 points > 65,536.
      final w = _header();
      w
        ..bits(9, 4) // absolute path
        ..bit(false)
        ..compactUint(300 - 2);
      for (var i = 0; i < 300; i++) {
        w
          ..bits((i % 16) + _margin, _coordBits)
          ..bits((i ~/ 16 % 16) + _margin, _coordBits);
      }
      for (var i = 0; i < 300; i++) {
        _repeatLast(w);
      }
      final result = _decodeV4(_end(w));
      expect(result, isA<McoimgInvalidResult>());
      expect(
        (result as McoimgInvalidResult).message,
        contains('decode budget'),
      );
    }, timeout: const Timeout(Duration(seconds: 20)));

    test('more full-canvas raster layers than the pixel budget allows', () {
      final body = _codec.encodeV4Body(_bigMixed(5));
      final watch = Stopwatch()..start();
      final result = _decodeV4(body);
      expect(result, isA<McoimgInvalidResult>());
      expect(
        (result as McoimgInvalidResult).message,
        contains('decode budget'),
      );
      expect(watch.elapsed, lessThan(const Duration(seconds: 5)));
    }, timeout: const Timeout(Duration(seconds: 60)));
  });

  group('generous limits keep large valid documents', () {
    test('four full 256x256 raster layers plus 3000 figures decode', () {
      final document = _bigMixed(4, dots: 3000);
      final body = _codec.encodeV4Body(document);
      final result = _decodeV4(body);
      expect(result, isA<McoimgVectorResult>());
      final figures = (result as McoimgVectorResult).decoded.document.figures;
      expect(figures, hasLength(3004));
      expect(figures.whereType<MCOImageV4RasterLayer>(), hasLength(4));
    }, timeout: const Timeout(Duration(seconds: 60)));

    test('a 256x256 v3 raster still decodes', () {
      final image = MCOImage(
        width: 256,
        height: 256,
        paletteProfile: PaletteProfile.master8,
        pixels: List<int>.generate(
          65536,
          (i) => (i ~/ 256 ~/ 4 + i % 256 ~/ 8) % 8,
        ),
      );
      final body = _codec.encodeV3Body(
        image,
        compressionLevel: mcoImageCompressionLevelNormal,
      );
      final result = _codec.decodeBody(version: McoimgVersion.v3, body: body);
      expect(result, isA<McoimgRasterResult>());
      expect((result as McoimgRasterResult).image.pixels, image.pixels);
    }, timeout: const Timeout(Duration(seconds: 60)));
  });

  group('seeded fuzzing', () {
    final seeds = <({McoimgVersion version, Uint8List body})>[
      (
        version: McoimgVersion.v3,
        body: tryParseMcoimgTextToken(_coffeeV3)!.body,
      ),
      (
        version: McoimgVersion.v4,
        body: tryParseMcoimgTextToken(_coffeeV4)!.body,
      ),
      (version: McoimgVersion.v4, body: _codec.encodeV4Body(_vectorSample())),
      (
        version: McoimgVersion.v3,
        body: MCOImageV3Codec()
            .encode(
              MCOImage(
                width: 24,
                height: 12,
                paletteProfile: PaletteProfile.dynamicGlobal64,
                pixels: List<int>.generate(288, (i) => _dynamicColors[i % 5]),
                transparentColor: _dynamicColors[0],
              ),
              includePacketNonce: true,
            )
            .body,
      ),
    ];

    test('mutated bodies never throw and stay bounded', () {
      final random = math.Random(739);
      final watch = Stopwatch()..start();
      var slowest = Duration.zero;
      var iterations = 0;
      for (final seed in seeds) {
        expect(
          _codec.decodeBody(version: seed.version, body: seed.body),
          isNot(isA<McoimgInvalidResult>()),
          reason: 'seed must be valid',
        );
        for (var i = 0; i < 1500; i++) {
          final mutated = _mutate(seed.body, random);
          final one = Stopwatch()..start();
          final result = _codec.decodeBody(
            version: seed.version,
            body: mutated,
          );
          one.stop();
          expect(result, isA<McoimgDecodeResult>());
          if (one.elapsed > slowest) slowest = one.elapsed;
          iterations++;
        }
      }
      expect(iterations, 6000);
      expect(slowest, lessThan(const Duration(seconds: 1)));
      expect(watch.elapsed, lessThan(const Duration(seconds: 90)));
    }, timeout: const Timeout(Duration(minutes: 3)));
  });
}

Uint8List _mutate(Uint8List source, math.Random random) {
  final bytes = List<int>.of(source);
  switch (random.nextInt(5)) {
    case 0: // bit flips
      final flips = 1 + random.nextInt(8);
      for (var i = 0; i < flips && bytes.isNotEmpty; i++) {
        final index = random.nextInt(bytes.length);
        bytes[index] ^= 1 << random.nextInt(8);
      }
    case 1: // truncation
      bytes.length = random.nextInt(bytes.length + 1);
    case 2: // extension
      final extra = 1 + random.nextInt(32);
      for (var i = 0; i < extra; i++) {
        bytes.add(random.nextInt(256));
      }
    case 3: // overwrite a span with random bytes
      if (bytes.isNotEmpty) {
        final start = random.nextInt(bytes.length);
        final length = math.min(1 + random.nextInt(6), bytes.length - start);
        for (var i = 0; i < length; i++) {
          bytes[start + i] = random.nextInt(256);
        }
      }
    default: // fully random body of similar size
      final length = random.nextInt(source.length + 16);
      bytes
        ..clear()
        ..addAll(List<int>.generate(length, (_) => random.nextInt(256)));
  }
  return Uint8List.fromList(bytes);
}

MCOImageV4Document _vectorSample() => MCOImageV4Document(
  width: 48,
  height: 32,
  paletteProfile: PaletteProfile.master16,
  palette: const <int>[0, 1, 4, 9],
  backgroundColor: 0,
  figures: <MCOImageV4Figure>[
    const MCOImageV4Line(
      start: MCOImageV4Point(1, 1),
      end: MCOImageV4Point(40, 20),
      style: MCOImageV4Style(strokeColor: 1, strokeWidth: 2),
    ),
    const MCOImageV4Rect(
      first: MCOImageV4Point(4, 4),
      second: MCOImageV4Point(20, 4),
      third: MCOImageV4Point(4, 14),
      style: MCOImageV4Style(fillColor: 2, strokeColor: 1),
    ),
    MCOImageV4Path(
      points: const <MCOImageV4Point>[
        MCOImageV4Point(10, 20),
        MCOImageV4Point(14, 28),
        MCOImageV4Point(22, 24),
      ],
      closed: true,
      style: const MCOImageV4Style(fillColor: 3, strokeColor: 1),
    ),
    MCOImageV4Group(
      figures: const <MCOImageV4Figure>[
        MCOImageV4Dot(
          point: MCOImageV4Point(30, 5),
          style: MCOImageV4Style(strokeColor: 1),
        ),
        MCOImageV4Dot(
          point: MCOImageV4Point(32, 5),
          style: MCOImageV4Style(strokeColor: 1),
        ),
      ],
    ),
    const MCOImageV4Text(
      origin: MCOImageV4Point(2, 22),
      fontSize: 6,
      align: MCOImageV4TextAlign.left,
      text: 'Coffee break?',
      style: MCOImageV4Style(strokeColor: 1),
    ),
  ],
);

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';
