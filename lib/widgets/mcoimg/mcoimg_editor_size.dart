import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../models/mcoimg/mcoimg_editor_document.dart';
import '../../models/mcoimg/mcoimg_encoding_candidate.dart';
import '../../services/mcoimg/mcoimg_codec_service.dart';
import '../../services/mcoimg/mcoimg_transport.dart';

/// Size of the smallest encoding that keeps the whole drawing: bytes on the
/// transport against its [budget], or the body alone when no transport is
/// known ([budget] null).
@immutable
class McoimgLiveSize {
  final McoimgVersion version;
  final int bytes;
  final int? budget;

  const McoimgLiveSize({
    required this.version,
    required this.bytes,
    this.budget,
  });

  bool get fits => budget == null || bytes <= budget!;

  int get over => budget != null && bytes > budget! ? bytes - budget! : 0;
}

/// Request sent to the encoder: the document without its import source,
/// which the encoder does not need.
@immutable
class McoimgLiveSizeRequest {
  final McoimgEditorDocument document;
  final McoimgSendContext? sendContext;

  const McoimgLiveSizeRequest(this.document, this.sendContext);
}

typedef McoimgLiveSizeRunner =
    Future<McoimgLiveSize?> Function(McoimgLiveSizeRequest request);

/// Encodes [request] at Normal compression. Returns null when the drawing
/// cannot be encoded.
McoimgLiveSize? measureMcoimgDocument(McoimgLiveSizeRequest request) {
  const codec = McoimgCodecService();
  final document = request.document;
  final sendContext = request.sendContext;
  if (sendContext != null) {
    final candidates = codec
        .candidatesForDocument(
          document: document,
          sendContext: sendContext,
          compressionLevel: mcoImageCompressionLevelNormal,
        )
        .where((candidate) => candidate.equivalent)
        .toList();
    if (candidates.isEmpty) return null;
    candidates.sort(compareMcoimgCandidates);
    final best = candidates.first;
    return McoimgLiveSize(
      version: best.version,
      bytes: best.onTransportSize,
      budget: best.budget,
    );
  }
  final sizes = <(McoimgVersion, int)>[];
  if (document.isPureRaster) {
    try {
      sizes.add((
        McoimgVersion.v3,
        codec
            .encodeV3Body(
              document.toV3Image(),
              compressionLevel: mcoImageCompressionLevelNormal,
            )
            .length,
      ));
    } on Object {
      // Fall through to v4.
    }
  }
  try {
    sizes.add((
      McoimgVersion.v4,
      codec
          .encodeV4Body(
            document.toV4Document(),
            compressionLevel: mcoImageCompressionLevelNormal,
          )
          .length,
    ));
  } on Object {
    // Leave v4 out when the document cannot encode as v4.
  }
  if (sizes.isEmpty) return null;
  // Smallest body, v3 first on a tie.
  final best = sizes.reduce((a, b) => b.$2 < a.$2 ? b : a);
  return McoimgLiveSize(version: best.$1, bytes: best.$2);
}

Future<McoimgLiveSize?> _defaultRunner(McoimgLiveSizeRequest request) {
  // compute runs on a background isolate natively and inline on web.
  return compute(measureMcoimgDocument, request);
}

/// Debounced live size for the editor. Every [update] gets a higher
/// revision; a result that finishes after a newer update is dropped, so the
/// readout never shows the size of an older drawing.
class McoimgLiveSizeController extends ChangeNotifier {
  McoimgLiveSizeController({
    McoimgSendContext? sendContext,
    this.debounce = const Duration(milliseconds: 250),
    McoimgLiveSizeRunner? runner,
  }) : _sendContext = sendContext,
       _runner = runner ?? _defaultRunner;

  final Duration debounce;
  final McoimgLiveSizeRunner _runner;
  McoimgSendContext? _sendContext;

  static const int _cacheLimit = 24;
  final Map<Object, McoimgLiveSize?> _cache = <Object, McoimgLiveSize?>{};

  Timer? _timer;
  int _revision = 0;
  McoimgEditorDocument? _document;
  bool _disposed = false;

  McoimgLiveSize? _result;
  bool _pending = false;
  bool _failed = false;

  /// Latest size, for the current revision once [pending] is false.
  McoimgLiveSize? get result => _result;

  /// True while the current drawing is being measured.
  bool get pending => _pending;

  /// True when the current drawing cannot be encoded.
  bool get failed => _failed;

  int get revision => _revision;

  McoimgSendContext? get sendContext => _sendContext;

  set sendContext(McoimgSendContext? value) {
    if (value == _sendContext) return;
    _sendContext = value;
    final document = _document;
    if (document != null) update(document);
  }

  void update(McoimgEditorDocument document) {
    _document = document;
    final revision = ++_revision;
    _timer?.cancel();
    final key = Object.hash(document.contentKey, _sendContext);
    if (_cache.containsKey(key)) {
      _finish(revision, _cache[key]);
      return;
    }
    if (!_pending) {
      _pending = true;
      notifyListeners();
    }
    _timer = Timer(debounce, () => _run(revision, document, key));
  }

  Future<void> _run(
    int revision,
    McoimgEditorDocument document,
    Object key,
  ) async {
    McoimgLiveSize? size;
    try {
      size = await _runner(
        McoimgLiveSizeRequest(document.copyWith(source: null), _sendContext),
      );
    } on Object {
      size = null;
    }
    if (_disposed) return;
    _cache[key] = size;
    while (_cache.length > _cacheLimit) {
      _cache.remove(_cache.keys.first);
    }
    _finish(revision, size);
  }

  void _finish(int revision, McoimgLiveSize? size) {
    if (_disposed || revision != _revision) return;
    _result = size;
    _failed = size == null;
    _pending = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _timer?.cancel();
    super.dispose();
  }
}
