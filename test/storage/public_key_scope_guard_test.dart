import 'package:flutter_test/flutter_test.dart';
import 'package:meshcore_open/models/path_history.dart';
import 'package:meshcore_open/services/storage_service.dart';
import 'package:meshcore_open/storage/bookmark_store.dart';
import 'package:meshcore_open/storage/channel_message_store.dart';
import 'package:meshcore_open/storage/channel_order_store.dart';
import 'package:meshcore_open/storage/channel_region_store.dart';
import 'package:meshcore_open/storage/channel_settings_store.dart';
import 'package:meshcore_open/storage/channel_store.dart';
import 'package:meshcore_open/storage/community_store.dart';
import 'package:meshcore_open/storage/contact_added_at_store.dart';
import 'package:meshcore_open/storage/contact_discovery_store.dart';
import 'package:meshcore_open/storage/contact_group_store.dart';
import 'package:meshcore_open/storage/contact_settings_store.dart';
import 'package:meshcore_open/storage/contact_store.dart';
import 'package:meshcore_open/storage/history_store.dart';
import 'package:meshcore_open/storage/message_store.dart';
import 'package:meshcore_open/storage/prefs_manager.dart';
import 'package:meshcore_open/storage/region_store.dart';
import 'package:meshcore_open/storage/unread_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _scope = '0123456789';
const _fullKey =
    '0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';
const _elevenCharKey = '${_scope}a';
const _nineCharKey = '012345678';

class _StoreBinding {
  final String name;
  final void Function(String value) setScope;
  final String Function() getScope;
  final String Function()? getKeyFor;

  const _StoreBinding({
    required this.name,
    required this.setScope,
    required this.getScope,
    this.getKeyFor,
  });
}

List<_StoreBinding> _createAllStorageStores() {
  final bookmark = BookmarkStore();
  final channelMessage = ChannelMessageStore();
  final channelOrder = ChannelOrderStore();
  final channelRegion = ChannelRegionStore();
  final channelSettings = ChannelSettingsStore();
  final channel = ChannelStore();
  final community = CommunityStore();
  final contactAddedAt = ContactAddedAtStore();
  final contactDiscovery = ContactDiscoveryStore();
  final contactGroup = ContactGroupStore();
  final contactSettings = ContactSettingsStore();
  final contact = ContactStore();
  final message = MessageStore();
  final region = RegionStore();
  final unread = UnreadStore();

  return [
    _StoreBinding(
      name: 'BookmarkStore',
      setScope: (v) => bookmark.setPublicKeyHex = v,
      getScope: () => bookmark.publicKeyHex,
      getKeyFor: () => bookmark.keyFor,
    ),
    _StoreBinding(
      name: 'ChannelMessageStore',
      setScope: (v) => channelMessage.setPublicKeyHex = v,
      getScope: () => channelMessage.publicKeyHex,
      getKeyFor: () => channelMessage.keyFor,
    ),
    _StoreBinding(
      name: 'ChannelOrderStore',
      setScope: (v) => channelOrder.setPublicKeyHex = v,
      getScope: () => channelOrder.publicKeyHex,
      getKeyFor: () => channelOrder.keyFor,
    ),
    _StoreBinding(
      name: 'ChannelRegionStore',
      setScope: (v) => channelRegion.setPublicKeyHex = v,
      getScope: () => channelRegion.publicKeyHex,
      getKeyFor: () => channelRegion.keyFor,
    ),
    _StoreBinding(
      name: 'ChannelSettingsStore',
      setScope: (v) => channelSettings.setPublicKeyHex = v,
      getScope: () => channelSettings.publicKeyHex,
      getKeyFor: () => channelSettings.keyFor,
    ),
    _StoreBinding(
      name: 'ChannelStore',
      setScope: (v) => channel.setPublicKeyHex = v,
      getScope: () => channel.publicKeyHex,
      getKeyFor: () => channel.keyFor,
    ),
    _StoreBinding(
      name: 'CommunityStore',
      setScope: (v) => community.setPublicKeyHex = v,
      getScope: () => community.publicKeyHex,
      getKeyFor: () => community.keyFor,
    ),
    _StoreBinding(
      name: 'ContactAddedAtStore',
      setScope: (v) => contactAddedAt.setPublicKeyHex = v,
      getScope: () => contactAddedAt.publicKeyHex,
      getKeyFor: () => contactAddedAt.keyFor,
    ),
    _StoreBinding(
      name: 'ContactDiscoveryStore',
      setScope: (v) => contactDiscovery.setPublicKeyHex = v,
      getScope: () => contactDiscovery.publicKeyHex,
      getKeyFor: () => contactDiscovery.keyFor,
    ),
    _StoreBinding(
      name: 'ContactGroupStore',
      setScope: (v) => contactGroup.setPublicKeyHex = v,
      getScope: () => contactGroup.publicKeyHex,
      getKeyFor: () => contactGroup.keyFor,
    ),
    _StoreBinding(
      name: 'ContactSettingsStore',
      setScope: (v) => contactSettings.setPublicKeyHex = v,
      getScope: () => contactSettings.publicKeyHex,
      getKeyFor: () => contactSettings.keyFor,
    ),
    _StoreBinding(
      name: 'ContactStore',
      setScope: (v) => contact.setPublicKeyHex = v,
      getScope: () => contact.publicKeyHex,
      getKeyFor: () => contact.keyFor,
    ),
    _StoreBinding(
      name: 'MessageStore',
      setScope: (v) => message.setPublicKeyHex = v,
      getScope: () => message.publicKeyHex,
      getKeyFor: () => message.keyFor,
    ),
    _StoreBinding(
      name: 'RegionStore',
      setScope: (v) => region.setPublicKeyHex = v,
      getScope: () => region.publicKeyHex,
    ),
    _StoreBinding(
      name: 'UnreadStore',
      setScope: (v) => unread.setPublicKeyHex = v,
      getScope: () => unread.publicKeyHex,
      getKeyFor: () => unread.keyFor,
    ),
  ];
}

Future<void> _initPrefs() async {
  SharedPreferences.setMockInitialValues({});
  PrefsManager.reset();
  HistoryStore.reset();
  await PrefsManager.initialize();
}

void main() {
  group('setPublicKeyHex length guard consistency across storage classes', () {
    test('accepts 64-char keys, 11-char keys, and 10-char scopes identically '
        'across all lib/storage stores', () {
      expect(_fullKey.length, 64);
      expect(_elevenCharKey.length, 11);
      expect(_scope.length, 10);
      expect(_nineCharKey.length, 9);

      for (final store in _createAllStorageStores()) {
        store.setScope(_fullKey);
        expect(store.getScope(), _scope, reason: '${store.name} 64-char key');
        final fullKeyFor = store.getKeyFor?.call();

        store.setScope(_elevenCharKey);
        expect(store.getScope(), _scope, reason: '${store.name} 11-char key');
        expect(
          store.getKeyFor?.call(),
          fullKeyFor,
          reason: '${store.name} 11-char keyFor',
        );

        store.setScope(_scope);
        expect(store.getScope(), _scope, reason: '${store.name} 10-char scope');
        expect(
          store.getKeyFor?.call(),
          fullKeyFor,
          reason: '${store.name} 10-char keyFor matches 64-char keyFor',
        );
      }
    });

    test('clears publicKeyHex for <10-char and empty strings across all '
        'lib/storage stores', () {
      for (final store in _createAllStorageStores()) {
        store.setScope(_fullKey);
        expect(store.getScope(), _scope, reason: '${store.name} seeded scope');

        store.setScope(_nineCharKey);
        expect(store.getScope(), '', reason: '${store.name} 9-char key');

        store.setScope(_scope);
        expect(store.getScope(), _scope, reason: '${store.name} re-seeded');

        store.setScope('');
        expect(store.getScope(), '', reason: '${store.name} empty string');
      }
    });

    test(
      'StorageService scopes path history identically for 10-char and '
      '64-char keys and clears scope for <10-char and empty strings',
      () async {
        await _initPrefs();

        final history = ContactPathHistory(
          contactPubKeyHex: 'c1',
          recentPaths: const [],
        );

        final byFullKey = StorageService()..setPublicKeyHex = _fullKey;
        await byFullKey.savePathHistory('c1', history);
        expect(
          PrefsManager.instance.containsKey('path_history_${_scope}_c1'),
          isTrue,
        );

        final byScope = StorageService()..setPublicKeyHex = _scope;
        expect(await byScope.loadPathHistory('c1'), isNotNull);

        await byScope.savePathHistory('c2', history);
        expect(
          PrefsManager.instance.containsKey('path_history_${_scope}_c2'),
          isTrue,
        );
        expect(await byFullKey.loadPathHistory('c2'), isNotNull);

        byScope.setPublicKeyHex = _nineCharKey;
        await byScope.savePathHistory('c3', history);
        expect(PrefsManager.instance.containsKey('path_history_c3'), isTrue);
        expect(
          PrefsManager.instance.containsKey('path_history_${_nineCharKey}_c3'),
          isFalse,
        );

        byScope.setPublicKeyHex = _scope;
        byScope.setPublicKeyHex = '';
        await byScope.savePathHistory('c4', history);
        expect(PrefsManager.instance.containsKey('path_history_c4'), isTrue);
      },
    );
  });
}
