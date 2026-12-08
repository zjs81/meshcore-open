import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:isolate';

import 'package:flutter/foundation.dart';

import '../../helpers/mcoimg/mcoimg_v4_model.dart';
import '../../models/mcoimg/mcoimg_message.dart';
import 'mcoimg_codec_service.dart';
import 'mcoimg_transport.dart';

/// Decodes one MCOimg body synchronously. Must be a top-level or static
/// function (or a closure over sendable values) so it can run in an isolate.
typedef McoimgBodyDecoder =
    McoimgDecodeResult Function(McoimgVersion version, Uint8List body);

/// The default decoder: the vendored codecs behind [McoimgCodecService].
McoimgDecodeResult mcoimgDecodeBodySync(
  McoimgVersion version,
  Uint8List body,
) => const McoimgCodecService().decodeBody(version: version, body: body);

/// A decode that did not finish (it timed out, or the worker isolate failed),
/// as opposed to a body known to be malformed. Never cached, so the image
/// can be decoded again later.
class McoimgDecodeIncomplete extends McoimgInvalidResult {
  McoimgDecodeIncomplete({required super.message, super.body});
}

/// Rough heap size of a decode result, for bounding caches by memory: every
/// pixel of a raster (a `List<int>` slot each), plus figures and the body.
int mcoimgDecodeResultBytes(McoimgDecodeResult result) {
  const overhead = 256;
  final base = overhead + result.body.length;
  return switch (result) {
    McoimgRasterResult(:final image) => base + image.pixels.length * 8,
    McoimgVectorResult(:final decoded) =>
      base +
          decoded.canonicalDocument.length +
          decoded.document.palette.length * 8 +
          _figuresBytes(decoded.document.figures),
    _ => base,
  };
}

int _figuresBytes(List<MCOImageV4Figure> figures) {
  var total = 0;
  for (final figure in figures) {
    total += 64;
    switch (figure) {
      case MCOImageV4RasterLayer(:final pixels):
        total += pixels.length * 8;
      case MCOImageV4Path(:final points):
        total += points.length * 32;
      case MCOImageV4Text(:final text):
        total += text.length * 2;
      case MCOImageV4Group(:final figures):
        total += _figuresBytes(figures);
      default:
        break;
    }
  }
  return total;
}

/// Decodes received MCOimg bodies off the UI isolate.
///
/// On native platforms each decode runs in its own isolate, which is killed
/// when [timeout] passes, and the caller gets an invalid result. On web there
/// are no isolates for this, so the decode runs synchronously and relies on
/// the codec's decode budgets. Results are kept in an LRU cache keyed by
/// version and body bytes, bounded by entry count and approximate memory;
/// [McoimgDecodeIncomplete] results (timeouts, worker failures) are not cached.
class McoimgDecodeWorker {
  static const Duration defaultTimeout = Duration(seconds: 3);
  static const int defaultCacheSize = 128;
  static const int defaultMaxCacheBytes = 8 * 1024 * 1024;

  /// Shared worker for the app.
  static final McoimgDecodeWorker instance = McoimgDecodeWorker();

  final Duration timeout;
  final int cacheSize;

  /// Approximate memory the cached results may hold together (see
  /// [mcoimgDecodeResultBytes]).
  final int maxCacheBytes;
  final McoimgBodyDecoder _decoder;
  final bool _useIsolate;

  final LinkedHashMap<String, McoimgDecodeResult> _cache =
      LinkedHashMap<String, McoimgDecodeResult>();
  final Map<String, int> _cacheSizes = <String, int>{};
  int _cacheBytes = 0;
  final Map<String, Future<McoimgDecodeResult>> _inFlight =
      <String, Future<McoimgDecodeResult>>{};
  int _liveIsolates = 0;

  McoimgDecodeWorker({
    this.timeout = defaultTimeout,
    this.cacheSize = defaultCacheSize,
    this.maxCacheBytes = defaultMaxCacheBytes,
    McoimgBodyDecoder decoder = mcoimgDecodeBodySync,
    bool? useIsolate,
  }) : _decoder = decoder,
       _useIsolate = useIsolate ?? !kIsWeb;

  /// Decodes [body] as an MCOimg [version] body.
  Future<McoimgDecodeResult> decode({
    required McoimgVersion version,
    required Uint8List body,
  }) {
    final bytes = Uint8List.fromList(body);
    final key = _keyFor(version, bytes);
    final hit = _takeCached(key);
    if (hit != null) return SynchronousFuture<McoimgDecodeResult>(hit);
    final pending = _inFlight[key];
    if (pending != null) return pending;

    final future = _run(version, bytes, key);
    _inFlight[key] = future;
    future.whenComplete(() => _inFlight.remove(key));
    return future;
  }

  /// Parses a whole `im3:`/`im4:` message and decodes its body.
  Future<McoimgDecodeResult> decodeTextToken(String token) {
    final parsed = tryParseMcoimgTextToken(token);
    if (parsed == null) {
      return SynchronousFuture<McoimgDecodeResult>(
        McoimgInvalidResult(message: 'Not an MCOimg token'),
      );
    }
    return decode(version: parsed.version, body: parsed.body);
  }

  /// The cached result for [body], or null; never decodes.
  McoimgDecodeResult? cached({
    required McoimgVersion version,
    required Uint8List body,
  }) => _takeCached(_keyFor(version, body));

  void clearCache() {
    _cache.clear();
    _cacheSizes.clear();
    _cacheBytes = 0;
  }

  @visibleForTesting
  int get cacheLength => _cache.length;

  @visibleForTesting
  int get cacheBytes => _cacheBytes;

  /// Worker isolates that have not exited yet.
  @visibleForTesting
  int get liveIsolates => _liveIsolates;

  Future<McoimgDecodeResult> _run(
    McoimgVersion version,
    Uint8List bytes,
    String key,
  ) async {
    final result = _useIsolate
        ? await _decodeInIsolate(version, bytes)
        : _decodeGuarded(_decoder, version, bytes);
    if (result is! McoimgDecodeIncomplete) _remember(key, result);
    return result;
  }

  Future<McoimgDecodeResult> _decodeInIsolate(
    McoimgVersion version,
    Uint8List bytes,
  ) async {
    final port = ReceivePort();
    final completer = Completer<McoimgDecodeResult>();
    Isolate? isolate;

    void finish(McoimgDecodeResult result) {
      if (!completer.isCompleted) completer.complete(result);
    }

    port.listen((message) {
      if (message is McoimgDecodeResult) {
        finish(message);
      } else if (message == null) {
        // onExit notice, sent once the isolate has exited or been killed.
        _liveIsolates--;
        port.close();
        finish(
          McoimgDecodeIncomplete(message: 'Decode worker failed', body: bytes),
        );
      } else {
        // An uncaught error report: [error, stackTrace].
        finish(
          McoimgDecodeIncomplete(message: 'Decode worker failed', body: bytes),
        );
      }
    });

    _liveIsolates++;
    try {
      isolate = await Isolate.spawn<_McoimgDecodeRequest>(
        _decodeEntry,
        _McoimgDecodeRequest(port.sendPort, _decoder, version, bytes),
        onExit: port.sendPort,
        onError: port.sendPort,
        debugName: 'mcoimg-decode',
      );
    } on Object catch (error) {
      _liveIsolates--;
      port.close();
      return McoimgDecodeIncomplete(
        message: 'Decode worker unavailable: $error',
        body: bytes,
      );
    }

    final timer = Timer(timeout, () {
      if (completer.isCompleted) return;
      isolate?.kill(priority: Isolate.immediate);
      finish(McoimgDecodeIncomplete(message: 'Decode timed out', body: bytes));
    });
    final outcome = await completer.future;
    timer.cancel();
    return outcome;
  }

  String _keyFor(McoimgVersion version, Uint8List body) =>
      '${version.number}:${base64.encode(body)}';

  McoimgDecodeResult? _takeCached(String key) {
    final hit = _cache.remove(key);
    if (hit != null) _cache[key] = hit;
    return hit;
  }

  void _remember(String key, McoimgDecodeResult result) {
    final size = mcoimgDecodeResultBytes(result);
    if (cacheSize <= 0 || size > maxCacheBytes) return;
    _evict(key);
    _cache[key] = result;
    _cacheSizes[key] = size;
    _cacheBytes += size;
    while (_cache.length > cacheSize || _cacheBytes > maxCacheBytes) {
      _evict(_cache.keys.first);
    }
  }

  void _evict(String key) {
    _cache.remove(key);
    _cacheBytes -= _cacheSizes.remove(key) ?? 0;
  }
}

class _McoimgDecodeRequest {
  final SendPort reply;
  final McoimgBodyDecoder decoder;
  final McoimgVersion version;
  final Uint8List body;

  const _McoimgDecodeRequest(this.reply, this.decoder, this.version, this.body);
}

void _decodeEntry(_McoimgDecodeRequest request) {
  Isolate.exit(
    request.reply,
    _decodeGuarded(request.decoder, request.version, request.body),
  );
}

McoimgDecodeResult _decodeGuarded(
  McoimgBodyDecoder decoder,
  McoimgVersion version,
  Uint8List body,
) {
  try {
    return decoder(version, body);
  } on Object catch (error) {
    return McoimgInvalidResult(message: '$error', body: body);
  }
}
