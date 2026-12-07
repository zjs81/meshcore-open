import 'history_store.dart';
import 'prefs_manager.dart';

/// Web keeps histories in localStorage beside every other preference.
/// Chromium and Firefox allow an origin 5,242,880 characters, and the
/// preferences plugin escapes the app's JSON again (about 10% more), so
/// trimming at these sizes leaves room for new messages and settings.
const int webStorageLimit = 3500000;
const int webStorageTarget = 3000000;

Future<HistoryStore> createHistoryStore() async => WebHistoryStore();

class WebHistoryStore extends PreferencesHistoryStore {
  WebHistoryStore({
    this.limit = webStorageLimit,
    this.target = webStorageTarget,
  });

  final int limit;
  final int target;

  @override
  int get excessLength {
    final prefs = PrefsManager.instance;
    var total = 0;
    for (final key in prefs.getKeys()) {
      total += key.length + '${prefs.get(key)}'.length;
    }
    return total > limit ? total - target : 0;
  }
}
