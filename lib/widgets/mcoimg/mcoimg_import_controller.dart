import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

import '../../helpers/mcoimg/mcoimg_types.dart';
import '../../services/mcoimg/mcoimg_optimizer.dart';

/// Runs the import optimizer off the UI isolate as the settings change.
///
/// Each change bumps [revision] and is debounced, then the search runs at
/// Normal compression for quick feedback; the send preview encodes the
/// accepted drawing at High. A result from an earlier revision is dropped,
/// and starting a new search cancels the old one. [tryHarder] re-runs the
/// search at High and then Extreme, showing each better result as it
/// arrives, until [cancelTryHarder], a new change or [dispose] stops it.
class McoimgImportController extends ChangeNotifier {
  McoimgImportController({
    required this.source,
    required this.target,
    required McoimgImportSettings settings,
    McoimgWorkerRunner? runner,
    this.debounce = const Duration(milliseconds: 250),
  }) : _settings = settings,
       _runner = runner ?? runMcoimgWorker;

  final img.Image source;
  final McoimgBudgetTarget target;
  final Duration debounce;
  final McoimgWorkerRunner _runner;

  McoimgImportSettings _settings;
  McoimgImportSettings get settings => _settings;

  McoimgOptimizationResult? _result;
  int? _resultRevision;

  /// The latest result. It may belong to an earlier revision while
  /// [pending]; see [isCurrent].
  McoimgOptimizationResult? get result => _result;

  int _revision = 0;
  int get revision => _revision;

  /// Whether [result] matches the current settings.
  bool get isCurrent => _result != null && _resultRevision == _revision;

  Timer? _timer;
  McoimgWorkerTask<McoimgOptimizationResult>? _task;
  McoimgWorkerTask<McoimgOptimizationResult>? _extremeTask;
  bool _disposed = false;
  Object? _error;

  /// The error of the last failed search, if any.
  Object? get error => _error;

  /// A search for the current settings is waiting or running.
  bool get pending => _timer != null || _task != null;

  /// A [tryHarder] search is running.
  bool get tryingHarder => _extremeTask != null;

  /// Starts the first search without waiting for the debounce.
  void start() => _schedule(immediate: true);

  void update(McoimgImportSettings settings) {
    _settings = settings;
    _schedule();
  }

  void _schedule({bool immediate = false}) {
    _revision++;
    _cancelWork();
    final revision = _revision;
    _timer = Timer(immediate ? Duration.zero : debounce, () {
      _timer = null;
      _launch(revision, escalationLevel: null);
    });
    notifyListeners();
  }

  void _cancelWork() {
    _timer?.cancel();
    _timer = null;
    _task?.cancel();
    _task = null;
    _extremeTask?.cancel();
    _extremeTask = null;
  }

  void _launch(int revision, {required int? escalationLevel}) {
    final extreme = escalationLevel != null;
    final task = _runner(
      mcoimgOptimizeJob,
      McoimgOptimizeRequest(
        source: source,
        settings: _settings,
        target: target,
        compressionLevel: mcoImageCompressionLevelNormal,
        escalationLevel: escalationLevel,
      ),
    );
    if (extreme) {
      _extremeTask = task;
    } else {
      _task = task;
    }
    _error = null;
    notifyListeners();

    bool stillOurs() {
      if (_disposed || revision != _revision) return false;
      return extreme ? identical(_extremeTask, task) : identical(_task, task);
    }

    void finished() {
      if (extreme) {
        _extremeTask = null;
      } else {
        _task = null;
      }
    }

    task.result.then(
      (result) {
        if (!stillOurs()) return;
        finished();
        if (result != null) {
          _result = result;
          _resultRevision = revision;
        }
        notifyListeners();
        if (result != null && escalationLevel == mcoImageCompressionLevelHigh) {
          _launch(revision, escalationLevel: mcoImageCompressionLevelExtreme);
        }
      },
      onError: (Object error) {
        if (!stillOurs()) return;
        finished();
        _error = error;
        notifyListeners();
      },
    );
  }

  /// Searches harder for the current settings: High, then Extreme.
  void tryHarder() {
    if (_extremeTask != null || _disposed || pending) return;
    _launch(_revision, escalationLevel: mcoImageCompressionLevelHigh);
  }

  void cancelTryHarder() {
    if (_extremeTask == null) return;
    _extremeTask!.cancel();
    _extremeTask = null;
    notifyListeners();
  }

  /// Stops all work, for example when the result is accepted.
  void stop() {
    _cancelWork();
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelWork();
    super.dispose();
  }
}
