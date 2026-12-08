import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/helpers/mcoimg/mcoimg_types.dart';
import 'package:meshcore_open/models/mcoimg/mcoimg_message.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_decode_worker.dart';
import 'package:meshcore_open/services/mcoimg/mcoimg_transport.dart';

const String _coffeeV3 =
    r'''im3:wZV"eLAAXLAAAA:CE"AABtuWQAAA5FEABAAAAAAAAAoz%ZSAdZ>MozAAJ=0m|MCtEmb$&F0kY$72gA8)0m$BCt0mb$nG0kb$72AAfz%ZSA8Moz%Z3BAAAAAAA''';
const String _coffeeV4 =
    r'''im4:dZI@@X"S[JQAAABAAA:CE"AA5F:CCAAA%F:CAAAAAAAAnz%Z3B6y%Z>MBAa$O=(ZaSN=dbS"Emb$&F0Eb$;GyWb$O=TDQ$O=lDC"%Z>MuW>Moz%ZAAA''';

/// Never returns: stands in for a decode that runs away.
McoimgDecodeResult _spinForever(McoimgVersion version, Uint8List body) {
  var x = 0;
  while (true) {
    x = (x * 31 + 7) & 0xffff;
  }
}

/// Throws outside the codec's own error handling.
McoimgDecodeResult _throwing(McoimgVersion version, Uint8List body) =>
    throw StateError('boom');

/// A 512x512 raster (about 2 MB of pixel slots) for any body.
McoimgDecodeResult _bigRaster(McoimgVersion version, Uint8List body) =>
    McoimgRasterResult(
      image: MCOImage(
        width: 512,
        height: 512,
        paletteProfile: PaletteProfile.mono,
        pixels: List<int>.filled(512 * 512, 0),
      ),
      body: body,
    );

Future<void> _waitForNoIsolates(McoimgDecodeWorker worker) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (worker.liveIsolates > 0 && DateTime.now().isBefore(deadline)) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
}

void main() {
  group('isolate worker', () {
    test('decodes v3 and v4 bodies with full typed results', () async {
      final worker = McoimgDecodeWorker();
      final v3 = await worker.decodeTextToken(_coffeeV3);
      expect(v3, isA<McoimgRasterResult>());
      expect((v3 as McoimgRasterResult).image.width, 16);
      final v4 = await worker.decodeTextToken(_coffeeV4);
      expect(v4, isA<McoimgVectorResult>());
      expect((v4 as McoimgVectorResult).decoded.document.figures, hasLength(1));
      await _waitForNoIsolates(worker);
      expect(worker.liveIsolates, 0);
    });

    test('invalid bodies come back as invalid results', () async {
      final worker = McoimgDecodeWorker();
      final result = await worker.decode(
        version: McoimgVersion.v4,
        body: Uint8List.fromList(<int>[1]),
      );
      expect(result, isA<McoimgInvalidResult>());
      final notToken = await worker.decodeTextToken('hello');
      expect(notToken, isA<McoimgInvalidResult>());
    });

    test('a runaway decode times out and its isolate is killed', () async {
      final worker = McoimgDecodeWorker(
        timeout: const Duration(milliseconds: 300),
        decoder: _spinForever,
      );
      final body = Uint8List.fromList(<int>[1, 2, 3]);
      final watch = Stopwatch()..start();
      final result = await worker.decode(version: McoimgVersion.v4, body: body);
      expect(watch.elapsed, lessThan(const Duration(seconds: 3)));
      expect(result, isA<McoimgDecodeIncomplete>());
      expect((result as McoimgInvalidResult).message, contains('timed out'));
      expect(result.body, body);
      // The spinning isolate really exits rather than running on unseen.
      await _waitForNoIsolates(worker);
      expect(worker.liveIsolates, 0);
      // Timeouts are not cached, so a later attempt decodes again.
      expect(worker.cacheLength, 0);
      expect(worker.cached(version: McoimgVersion.v4, body: body), isNull);
    }, timeout: const Timeout(Duration(seconds: 20)));

    test('an escaping error becomes an invalid result', () async {
      final worker = McoimgDecodeWorker(decoder: _throwing);
      final result = await worker.decode(
        version: McoimgVersion.v3,
        body: Uint8List.fromList(<int>[1]),
      );
      expect(result, isA<McoimgInvalidResult>());
      // The decoder itself threw: a known-bad body, cached like any result.
      expect(result, isNot(isA<McoimgDecodeIncomplete>()));
    });

    test('a repeated body is served from the cache', () async {
      final worker = McoimgDecodeWorker();
      final body = tryParseMcoimgTextToken(_coffeeV3)!.body;
      expect(worker.cached(version: McoimgVersion.v3, body: body), isNull);
      final first = await worker.decode(version: McoimgVersion.v3, body: body);
      expect(worker.cacheLength, 1);
      // Same bytes in a different list instance hit the same entry.
      final second = await worker.decode(
        version: McoimgVersion.v3,
        body: Uint8List.fromList(body),
      );
      expect(identical(first, second), isTrue);
      expect(
        identical(worker.cached(version: McoimgVersion.v3, body: body), first),
        isTrue,
      );
      // The same bytes under another version are a separate entry.
      await worker.decode(version: McoimgVersion.v4, body: body);
      expect(worker.cacheLength, 2);
    });

    test('concurrent requests for one body share a decode', () async {
      final worker = McoimgDecodeWorker();
      final body = tryParseMcoimgTextToken(_coffeeV4)!.body;
      final results = await Future.wait(<Future<McoimgDecodeResult>>[
        worker.decode(version: McoimgVersion.v4, body: body),
        worker.decode(version: McoimgVersion.v4, body: body),
      ]);
      expect(identical(results[0], results[1]), isTrue);
    });
  });

  group('cache bounds', () {
    test('evicts the least recently used entry', () async {
      final worker = McoimgDecodeWorker(cacheSize: 2, useIsolate: false);
      final a = Uint8List.fromList(<int>[1]);
      final b = Uint8List.fromList(<int>[2]);
      final c = Uint8List.fromList(<int>[3]);
      await worker.decode(version: McoimgVersion.v3, body: a);
      await worker.decode(version: McoimgVersion.v3, body: b);
      // Touch a so b becomes the oldest.
      expect(worker.cached(version: McoimgVersion.v3, body: a), isNotNull);
      await worker.decode(version: McoimgVersion.v3, body: c);
      expect(worker.cacheLength, 2);
      expect(worker.cached(version: McoimgVersion.v3, body: b), isNull);
      expect(worker.cached(version: McoimgVersion.v3, body: a), isNotNull);
      expect(worker.cached(version: McoimgVersion.v3, body: c), isNotNull);
    });

    test('large results are bounded by approximate memory', () async {
      final worker = McoimgDecodeWorker(
        useIsolate: false,
        decoder: _bigRaster,
        maxCacheBytes: 5 * 1024 * 1024,
      );
      for (var i = 0; i < 10; i++) {
        await worker.decode(
          version: McoimgVersion.v3,
          body: Uint8List.fromList(<int>[i]),
        );
      }
      // Each result is about 2 MB, so only two fit, far fewer than 128.
      expect(worker.cacheLength, 2);
      expect(worker.cacheBytes, lessThanOrEqualTo(5 * 1024 * 1024));
      expect(
        worker.cached(version: McoimgVersion.v3, body: Uint8List(1)..[0] = 9),
        isNotNull,
      );
      expect(
        worker.cached(version: McoimgVersion.v3, body: Uint8List(1)),
        isNull,
      );
      worker.clearCache();
      expect(worker.cacheBytes, 0);
    });

    test('a result larger than the whole budget is not cached', () async {
      final worker = McoimgDecodeWorker(
        useIsolate: false,
        decoder: _bigRaster,
        maxCacheBytes: 1024 * 1024,
      );
      final result = await worker.decode(
        version: McoimgVersion.v3,
        body: Uint8List.fromList(<int>[1]),
      );
      expect(result, isA<McoimgRasterResult>());
      expect(worker.cacheLength, 0);
      expect(worker.cacheBytes, 0);
    });

    test('the shared decode cache is bounded by memory and skips '
        'unfinished decodes', () {
      for (var i = 0; i < 40; i++) {
        final body = Uint8List.fromList(<int>[0xEE, i]);
        rememberMcoimgDecode(
          version: McoimgVersion.v3,
          body: body,
          result: _bigRaster(McoimgVersion.v3, body),
        );
      }
      expect(mcoimgDecodeCacheBytes, lessThanOrEqualTo(8 * 1024 * 1024));
      final timedOut = Uint8List.fromList(<int>[0xEF]);
      rememberMcoimgDecode(
        version: McoimgVersion.v3,
        body: timedOut,
        result: McoimgDecodeIncomplete(message: 'Decode timed out'),
      );
      expect(
        cachedMcoimgDecode(version: McoimgVersion.v3, body: timedOut),
        isNull,
      );
    });

    test('the default cache holds at most 128 entries', () async {
      final worker = McoimgDecodeWorker(useIsolate: false);
      for (var i = 0; i < 200; i++) {
        await worker.decode(
          version: McoimgVersion.v4,
          body: Uint8List.fromList(<int>[i & 0xff, i >> 8]),
        );
      }
      expect(worker.cacheLength, McoimgDecodeWorker.defaultCacheSize);
    });
  });

  test('synchronous fallback (web) decodes in place', () async {
    final worker = McoimgDecodeWorker(useIsolate: false);
    final result = await worker.decodeTextToken(_coffeeV4);
    expect(result, isA<McoimgVectorResult>());
    expect(worker.liveIsolates, 0);
  });
}
