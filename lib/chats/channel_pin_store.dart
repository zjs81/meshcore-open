import '../storage/prefs_manager.dart';

/// Channels pinned to the top of Chats, stored per radio by channel ID
/// ([Channel.storageId]) so a pin follows its channel across slots.
class ChannelPinStore {
  static const String keyPrefix = 'channel_pins_';

  final String _scope;

  ChannelPinStore(String publicKeyHex)
    : _scope = publicKeyHex.length > 10
          ? publicKeyHex.substring(0, 10)
          : publicKeyHex;

  String get _key => '$keyPrefix$_scope';

  /// Read from memory, so it is cheap enough to call while building.
  Set<String> load() {
    if (_scope.isEmpty) return const {};
    return PrefsManager.instance.getStringList(_key)?.toSet() ?? const {};
  }

  Future<void> setPinned(String channelId, bool pinned) async {
    final pins = {...load()};
    final changed = pinned ? pins.add(channelId) : pins.remove(channelId);
    if (changed) await _save(pins);
  }

  /// Keeps the pin of a channel whose key, and so its ID, changed.
  Future<void> replace(String before, String after) async {
    final pins = {...load()};
    if (!pins.remove(before)) return;
    await _save(pins..add(after));
  }

  Future<void> _save(Set<String> pins) async {
    if (_scope.isEmpty) return;
    await PrefsManager.instance.setStringList(_key, pins.toList());
  }
}
