import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:provider/provider.dart';

import '../connector/meshcore_connector.dart';
import '../connector/meshcore_protocol.dart';
import '../connector/raw_packet.dart';
import '../helpers/path_helper.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/app_localizations.dart';
import '../l10n/contact_localization.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/channel_message.dart';
import '../models/heard_packet.dart';
import '../models/radio_stats_history.dart';
import '../services/ble_debug_log_service.dart';
import '../services/image_chunk_transport.dart';
import '../services/mcoimg/mcoimg_transport.dart';
import '../services/message_retry_service.dart';
import '../storage/region_store.dart';
import '../theme/mesh_theme.dart';
import '../utils/advert_signature.dart';
import '../utils/compact_duration.dart';
import '../utils/lora_airtime.dart';
import '../widgets/adaptive_app_bar_title.dart';
import '../widgets/chat_day_separator.dart';
import '../widgets/empty_state.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/node_info_sheet.dart';
import '../widgets/node_scan_sheet.dart';
import '../widgets/radio_disconnected_banner.dart';
import '../widgets/stat_tile_grid.dart';
import 'channel_chat_screen.dart';
import 'channel_message_path_screen.dart';
import 'repeaters_heard_screen.dart';

/// Packets the radio heard, newest first, one card each; later copies of a
/// packet stack on top of the first one heard. A tap opens a card in place
/// with what the app can read from it.
class PacketsHeardScreen extends StatefulWidget {
  const PacketsHeardScreen({super.key});

  @override
  State<PacketsHeardScreen> createState() => _PacketsHeardScreenState();
}

class _PacketsHeardScreenState extends State<PacketsHeardScreen> {
  final Set<BleRawLogRxEntry> _open = Set.identity();
  final Set<BleRawLogRxEntry> _bytesOpen = Set.identity();
  Expando<_Read> _reads = Expando();
  Object? _readsKey;

  /// Payload type shown alone, or null for every type.
  int? _type;
  bool _copiesOnly = false;

  Object? _dataKey;
  int? _dataLink;
  late _Data _data;

  /// The newest kept packet when [_data] was built: later ones are new.
  BleRawLogRxEntry? _dataLast;

  /// Set by the new packets chip: the list stays live, open card or not,
  /// until a card is opened again.
  bool _live = false;

  /// The list's first sliver, to scroll it to the top.
  final _top = GlobalKey();

  /// The packets as they would show now, for the chip's count while the
  /// list is held, built once per data change.
  Object? _pendingKey;
  _Data? _pending;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    // Under another page (TickerMode is off there) the selectors return
    // constants: nothing is read or rebuilt until it shows again.
    final shown = TickerMode.valuesOf(context).enabled;
    // Rebuild for a new heard packet or a new link, not for every frame.
    final (last, link) = context.select<BleDebugLogService, (Object?, int)>(
      (s) => shown ? (s.rawLogRxEntries.lastOrNull, s.link) : (null, 0),
    );
    final (connected, canScan) = context
        .select<MeshCoreConnector, (bool, bool)>(
          (c) => (c.isConnected, c.supportsNodeDiscover),
        );
    // Channel keys and the regions the app knows (saved, per channel, the
    // app and radio defaults) change what packets read as.
    final readsKey = context.select<MeshCoreConnector, int>(
      (c) => !shown
          ? 0
          : Object.hash(
              Object.hashAll([
                for (final ch in c.channels)
                  Object.hash(
                    ch.name,
                    Object.hashAll(ch.psk),
                    c.getChannelRegion(ch.index),
                  ),
              ]),
              Object.hashAll(RegionStore().loadRegions()),
              c.defaultRegion,
              c.defaultFloodScopeName,
              Object.hashAll(c.defaultFloodScopeKey ?? const []),
            ),
    );
    if (shown && readsKey != _readsKey) {
      _readsKey = readsKey;
      _reads = Expando();
    }
    // Contacts change only the marks ("New", "You").
    final contactsKey = context.select<MeshCoreConnector, (int, int)>(
      (c) => shown ? (c.contacts.length, c.discoveredContacts.length) : (0, 0),
    );
    final key = (last, connected ? link : null, readsKey, contactsKey);
    final log = context.read<BleDebugLogService>();
    // While a card is open what shows stays as it is: new packets wait,
    // counted on a chip, until it is tapped or the last card closes.
    final held =
        !_live &&
        _dataKey != null &&
        _visible(_data).any((i) => _open.contains(i.entry));
    // A cleared log or a new link shows at once, card open or not.
    final fresh = last == null || connected && link != _dataLink;
    if (key != _dataKey && (shown || _dataKey == null) && (!held || fresh)) {
      _dataKey = key;
      _dataLink = link;
      final entries = log.rawLogRxEntries;
      _dataLast = entries.lastOrNull;
      _data = _build(entries, connected ? link : null);
    }
    final data = _data;
    final items = _visible(data);
    var waiting = 0;
    if (held && shown && key != _dataKey) {
      final entries = log.rawLogRxEntries;
      if (key != _pendingKey) {
        _pendingKey = key;
        _pending = _build(entries, connected ? link : null);
      }
      final waited = Set<BleRawLogRxEntry>.identity();
      for (
        var i = entries.length - 1;
        i >= 0 && !identical(entries[i], _dataLast);
        i--
      ) {
        waited.add(entries[i]);
      }
      // Counted through the list's filter, as the tap shows them.
      waiting = _visible(
        _pending!,
      ).where((i) => waited.contains(i.entry)).length;
    }
    final filtered = _type != null || _copiesOnly;
    final twoColumns = StatTileGrid.twoColumnsFor(context);
    final clear = Semantics(
      button: true,
      child: InkWell(
        onTap: () => setState(() {
          _type = null;
          _copiesOnly = false;
        }),
        customBorder: const StadiumBorder(),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(8, 4, 12, 4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    l10n.packetsHeard_clearFilter,
                    textAlign: TextAlign.end,
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: scheme.primary),
                  ),
                ),
                const SizedBox(width: 4),
                Icon(Icons.close, size: 20, color: scheme.primary),
              ],
            ),
          ),
        ),
      ),
    );
    Widget card(_Info info) {
      final entry = info.entry;
      final card = _PacketCard(
        info: info,
        open: _open.contains(entry),
        bytesOpen: _bytesOpen.contains(entry),
        onToggle: () => setState(() {
          if (!_open.remove(entry)) {
            _open.add(entry);
            _live = false;
          }
        }),
        onToggleBytes: () => setState(() {
          if (!_bytesOpen.remove(entry)) _bytesOpen.add(entry);
        }),
      );
      return info.lead == null ? card : _CopyLink(info, card);
    }

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: AdaptiveAppBarTitle(l10n.packetsHeard_title),
        actions: [
          PopupMenuButton<void>(
            tooltip: l10n.contacts_moreOptions,
            // onTap runs after the menu closes: use the page's context.
            itemBuilder: (menuContext) => [
              PopupMenuItem(
                enabled: connected && canScan,
                onTap: () => showNodeScanSheet(
                  context,
                  context.read<MeshCoreConnector>(),
                ),
                child: MeshMenuItemRow(
                  icon: Icons.radar,
                  label: menuContext.l10n.discoveredContacts_scan,
                ),
              ),
              PopupMenuItem(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RepeatersHeardScreen(),
                  ),
                ),
                child: MeshMenuItemRow(
                  icon: Icons.cell_tower,
                  label: menuContext.l10n.repeatersHeard_title,
                ),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Stack(
          children: [
            CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  key: _top,
                  child: const RadioDisconnectedBanner(),
                ),
                if (data.infos.isEmpty) ...[
                  SliverToBoxAdapter(
                    child: SectionHeader(
                      l10n.packetsHeard_packets,
                      description: l10n.packetsHeard_description(
                        BleDebugLogService.maxEntries,
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      // The same space above and below it.
                      padding: const EdgeInsets.only(top: 32, bottom: 8),
                      child: EmptyState(
                        icon: Icons.inbox_outlined,
                        title: l10n.packetsHeard_empty,
                      ),
                    ),
                  ),
                ] else ...[
                  const SliverToBoxAdapter(child: SizedBox(height: 8)),
                  SliverToBoxAdapter(
                    child: _Stats(
                      data: data,
                      copiesOnly: _copiesOnly,
                      onCopies: () =>
                          setState(() => _copiesOnly = !_copiesOnly),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: _TypeCard(
                      counts: data.typeCounts,
                      selected: _type,
                      onSelect: (type) =>
                          setState(() => _type = _type == type ? null : type),
                    ),
                  ),
                  // The clear button sits beside the label and its
                  // description, so neither moves when a filter turns on; at
                  // large text it goes under them.
                  SliverToBoxAdapter(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: SectionHeader(
                            filtered
                                ? l10n.packetsHeard_listTitleFiltered(
                                    items.length,
                                    data.infos.length,
                                  )
                                : l10n.packetsHeard_listTitle(
                                    data.infos.length,
                                  ),
                            description: l10n.packetsHeard_description(
                              BleDebugLogService.maxEntries,
                            ),
                          ),
                        ),
                        if (filtered && twoColumns)
                          Padding(
                            // Centred on the label line (20 above it, 48 tall);
                            // the X lines up with the cards' chevrons.
                            padding: const EdgeInsets.only(top: 5, right: 12),
                            child: ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: MediaQuery.sizeOf(context).width / 2,
                              ),
                              child: clear,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (filtered && !twoColumns)
                    SliverToBoxAdapter(
                      child: Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(end: 12),
                          child: clear,
                        ),
                      ),
                    ),
                  if (items.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 32, bottom: 8),
                        child: EmptyState(
                          icon: Icons.search_off,
                          title: l10n.packetsHeard_noMatches,
                        ),
                      ),
                    ),
                  SliverList.builder(
                    itemCount: items.length,
                    itemBuilder: (context, i) => card(items[i]),
                  ),
                ],
                const SliverToBoxAdapter(child: SizedBox(height: 24)),
              ],
            ),
            // Floats at the top of the list, wherever it is scrolled.
            if (waiting > 0)
              Positioned(
                top: 8,
                left: 16,
                right: 16,
                child: Center(
                  child: ActionChip(
                    avatar: Icon(
                      Icons.arrow_upward,
                      size: 18,
                      color: scheme.primary,
                    ),
                    label: Text(
                      l10n.packetsHeard_newPackets(waiting),
                      semanticsLabel: l10n.packetsHeard_showNewPackets(waiting),
                      style: TextStyle(color: scheme.primary),
                    ),
                    backgroundColor: Color.alphaBlend(
                      scheme.primary.withValues(alpha: 0.12),
                      scheme.surface,
                    ),
                    side: BorderSide(
                      color: scheme.primary.withValues(alpha: 0.5),
                    ),
                    elevation: 3,
                    shadowColor: scheme.shadow,
                    materialTapTargetSize: MaterialTapTargetSize.padded,
                    // To the top first, then the new packets, so what is on
                    // screen doesn't jump before the scroll.
                    onPressed: () async {
                      if (_top.currentContext case final top?) {
                        await Scrollable.of(top).position.animateTo(
                          0,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeOut,
                        );
                      }
                      if (mounted) setState(() => _live = true);
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Reads, marks and groups the kept packets; runs once per data change.
  /// With [link], only that link's packets (while connected).
  _Data _build(List<BleRawLogRxEntry> entries, int? link) {
    final connector = context.read<MeshCoreConnector>();
    // Read only once an ACK needs it.
    late final retry = context.read<MessageRetryService>();
    // Offline, the last connected radio's.
    final selfHex = connector.storageKeyHex;
    final self = selfHex.isEmpty
        ? null
        : connector.selfPublicKey ?? hexToPubKey(selfHex);
    final lastRadio = connector.lastRadio;
    final selfName =
        connector.selfName ??
        (lastRadio?.publicKeyHex == selfHex && lastRadio!.name.isNotEmpty
            ? lastRadio.name
            : null);
    final selfPicture = senderPrefixFromKey(self);
    final contactKeys = {for (final c in connector.contacts) c.publicKeyHex};
    // A 1-byte hash is "you" only when no other known node starts with it.
    final others = {
      for (final c in connector.allContactsUnfiltered)
        if (c.publicKey.isNotEmpty && c.publicKeyHex != selfHex) c.publicKey[0],
    };
    final selfHash = self == null || self.isEmpty || others.contains(self[0])
        ? null
        : self[0];
    // Names from the nodes' own adverts, for a full key or an 8-byte prefix
    // (unlike a 1-byte hash, it matches one node); contacts win over
    // discovered nodes, and a placeholder named by the key is no name.
    final names = {
      for (final c in [...connector.discoveredContacts, ...connector.contacts])
        if (c.name.isNotEmpty &&
            !c.publicKeyHex.startsWith(c.name.toLowerCase()))
          c.publicKeyHex: c.name,
    };
    String? nameFor(Uint8List key) {
      final hex = pubKeyToHex(key);
      if (key.length == pubKeySize) return names[hex];
      final matches = names.keys
          .where((k) => k.startsWith(hex))
          .take(2)
          .toList();
      return matches.length == 1 ? names[matches.single] : null;
    }

    final infos = <_Info>[];
    for (final entry in entries) {
      if (link != null && entry.link != link) continue;
      final p = HeardPacket.of(entry);
      final info = _Info(p, _reads[entry] ??= _Read(connector, p));
      infos.add(info);
      switch (p.type) {
        case payloadTypeGRPTXT:
          final sender = info.read.channel?.sender;
          info.yours = sender != null && sender == selfName;
        case payloadTypeGRPDATA:
          final sender = info.read.picture?.senderPrefix;
          info.yours = sender != null && sender == selfPicture;
        case payloadTypeADVERT:
          final key = p.advert?.publicKey;
          if (key != null) {
            final hex = pubKeyToHex(key);
            info.yours = hex == selfHex;
            // Without the radio's key an own advert would read as new.
            info.isNew =
                selfHex.isNotEmpty && !info.yours && !contactKeys.contains(hex);
          }
          info.name = p.advert?.name;
          // Firmware drops an advert too short for its signature.
          if (p.signatureValid == null &&
              p.payload.length >= advertSignedHeaderLen) {
            p.checkSignature().then((_) {
              if (mounted) setState(() {});
            });
          }
        case payloadTypeACK:
        case payloadTypeMULTIPART:
          final code = p.ackCode;
          info.ownAck = code != null && retry.isOwnAck(code);
        case payloadTypeTRACE:
          final tag = p.trace?.tag;
          info.yours = tag != null && connector.isOwnTraceTag(tag);
        case payloadTypeCONTROL:
          final answer = p.discoverAnswer;
          if (answer != null) {
            info.yourScan = connector.isOwnScanTag(answer.tag);
            info.name = nameFor(answer.key);
          }
        default:
          if (p.addresses case final a?) {
            info.toYou = a.to == selfHash;
            info.yours = a.from.length == 1
                ? a.from[0] == selfHash
                : listEquals(a.from, self);
            // An anonymous request carries the sender's whole key.
            if (a.from.length == pubKeySize && !info.yours) {
              info.name = nameFor(a.from);
            }
          }
      }
    }

    // Copies share a hash and a link. A group stays where its oldest kept
    // copy landed, with the later ones on top of it, newest first.
    String? groupKey(_Info i) =>
        i.packet.hash == null ? null : '${i.entry.link}:${i.packet.hash}';
    final byHash = <String, List<_Info>>{};
    for (final info in infos) {
      final key = groupKey(info);
      if (key != null) (byHash[key] ??= []).add(info);
    }
    final groups = <List<_Info>>[];
    for (final info in infos.reversed) {
      final key = groupKey(info);
      final members = key == null ? [info] : byHash[key]!;
      if (!identical(members.first, info)) continue;
      groups.add(members);
      final lead = members.first;
      // The first copies may be gone from the store: number from the lead's
      // real place among the copies heard. A packet that can't be read is
      // never grouped, so it is a first copy.
      final first = key == null ? 1 : lead.entry.copy;
      for (var i = 0; i < members.length; i++) {
        final m = members[i];
        m.number = first + i;
        m.of = first + members.length - 1;
        if (i > 0) {
          m.lead = lead;
          m.topCopy = i == members.length - 1;
        }
      }
    }

    // The time packets were heard in: first to last packet of each link, so
    // the time between links doesn't count.
    final links = <int, (DateTime, DateTime)>{};
    final typeCounts = <int, int>{};
    for (final info in infos) {
      final t = info.packet.time;
      links.update(info.entry.link, (s) => (s.$1, t), ifAbsent: () => (t, t));
      typeCounts.update(info.packet.type, (n) => n + 1, ifAbsent: () => 1);
    }
    final order = _typeCodes.keys.toList();
    int rank(int type) {
      final i = order.indexOf(type);
      if (i >= 0) return i;
      return type == HeardPacket.unreadable ? 100 : 50 + type;
    }

    return _Data(
      infos: infos,
      groups: groups,
      span: links.values.fold(
        Duration.zero,
        (sum, s) => sum + s.$2.difference(s.$1),
      ),
      typeCounts: Map.fromEntries(
        typeCounts.entries.toList()
          ..sort((a, b) => rank(a.key).compareTo(rank(b.key))),
      ),
    );
  }

  List<_Info> _visible(_Data data) => [
    for (final group in data.groups)
      if ((_type == null || group.first.packet.type == _type) &&
          (!_copiesOnly || group.first.of > 1)) ...[
        ...group.skip(1).toList().reversed,
        group.first,
      ],
  ];
}

/// What the app reads from a packet with its channel keys and saved regions,
/// once per entry.
class _Read {
  _Read(MeshCoreConnector connector, HeardPacket p)
    : channel = p.channelHash == null
          ? null
          : connector.readChannelPacket(p.type, p.payload),
      region = p.regionScoped
          ? connector.resolveTransportRegion(p.packet!)
          : null,
      // Codes 0, 0 mean "send to nowhere" (firmware `isShare`): repeaters
      // don't pass it on.
      nowhere = p.packet?.transportCodes?.every((b) => b == 0) ?? false;

  final ChannelPacketRead? channel;

  /// The region of a region flood when it is one the app knows.
  final String? region;
  final bool nowhere;

  late final ImageChunkHeader? picture =
      channel?.dataType == dataTypeAeicImage && channel?.data != null
      ? parseImageChunkHeader(channel!.data!)
      : null;

  /// The region by name, else what the codes say.
  String regionName(AppLocalizations l10n) =>
      region ??
      (nowhere
          ? l10n.packetsHeard_regionNowhere
          : l10n.packetsHeard_regionUnknown);
}

/// A kept packet with its marks and its place among its copies.
class _Info {
  _Info(this.packet, this.read);

  final HeardPacket packet;
  final _Read read;

  /// Sent by your radio (from your hash, key or name).
  bool yours = false;
  bool yourScan = false;
  bool isNew = false;
  bool toYou = false;
  bool ownAck = false;

  /// The node's name where it is certain: an advert's own, or a known
  /// node's for a full key (scan answers, anonymous requests).
  String? name;

  /// Which copy it is, of how many heard.
  int number = 1;
  int of = 1;

  /// The group's oldest kept copy, for a later copy; null for that one.
  _Info? lead;

  /// The newest copy, on top of its group.
  bool topCopy = false;

  BleRawLogRxEntry get entry => packet.entry;
}

class _Data {
  _Data({
    required this.infos,
    required this.groups,
    required this.span,
    required this.typeCounts,
  });

  /// Oldest first.
  final List<_Info> infos;

  /// Newest group first, each oldest copy first.
  final List<List<_Info>> groups;

  /// From the first to the last packet, added up over the links.
  final Duration span;

  /// Packets per payload type, in the type bar's order.
  final Map<int, int> typeCounts;
}

/// One colour per family: channel traffic, adverts, traffic between two
/// nodes, and the rest.
Color _typeColor(ColorScheme scheme, int type) => switch (type) {
  payloadTypeGRPTXT || payloadTypeGRPDATA => scheme.primary,
  payloadTypeADVERT => scheme.secondary,
  payloadTypeTXTMSG ||
  payloadTypeACK ||
  payloadTypeMULTIPART ||
  payloadTypePATH ||
  payloadTypeREQ ||
  payloadTypeRESPONSE ||
  payloadTypeANONREQ => scheme.tertiary,
  _ => scheme.onSurfaceVariant,
};

String _typeName(AppLocalizations l10n, int type) => switch (type) {
  payloadTypeADVERT => l10n.packetsHeard_typeAdvert,
  payloadTypeGRPTXT => l10n.packetsHeard_typeChannelMessage,
  payloadTypeGRPDATA => l10n.packetsHeard_typeChannelData,
  payloadTypeTXTMSG => l10n.packetsHeard_typeDirectMessage,
  payloadTypeACK => l10n.packetsHeard_typeAck,
  payloadTypePATH => l10n.packetsHeard_typePath,
  payloadTypeTRACE => l10n.packetsHeard_typeTrace,
  payloadTypeREQ => l10n.packetsHeard_typeRequest,
  payloadTypeRESPONSE => l10n.packetsHeard_typeResponse,
  payloadTypeANONREQ => l10n.packetsHeard_typeAnonRequest,
  payloadTypeCONTROL => l10n.packetsHeard_typeControl,
  payloadTypeMULTIPART => l10n.packetsHeard_typeMultipart,
  payloadTypeRawCustom => l10n.packetsHeard_typeRaw,
  HeardPacket.unreadable => l10n.packetsHeard_typeUnreadable,
  _ => l10n.packetsHeard_typeOther(type),
};

/// Legend codes, in the type bar's order.
const _typeCodes = {
  payloadTypeGRPTXT: 'grp',
  payloadTypeGRPDATA: 'dat',
  payloadTypeADVERT: 'adv',
  payloadTypeTXTMSG: 'dm',
  payloadTypeACK: 'ack',
  payloadTypeMULTIPART: 'multi',
  payloadTypePATH: 'pth',
  payloadTypeREQ: 'req',
  payloadTypeRESPONSE: 'rsp',
  payloadTypeANONREQ: 'anon',
  payloadTypeTRACE: 'trc',
  payloadTypeCONTROL: 'ctl',
  payloadTypeRawCustom: 'raw',
};

String _typeCode(AppLocalizations l10n, int type) {
  final code = type == HeardPacket.unreadable ? 'bad' : _typeCodes[type];
  return code == null
      ? l10n.packetsHeard_typeCodeOther(type)
      : l10n.packetsHeard_typeCode(code);
}

String _db(AppLocalizations l10n, double snr) =>
    l10n.packetsHeard_db(snr.toStringAsFixed(1));

String _hex(int value, [int digits = 8]) =>
    value.toRadixString(16).padLeft(digits, '0').toUpperCase();

/// "14:31:19", with the day when it isn't today.
String _time(BuildContext context, DateTime t) {
  final time = formatChatTimeWithSeconds(context, t);
  return isSameChatDay(t, DateTime.now())
      ? time
      : '${formatChatDayLabel(context, t)}, $time';
}

/// Node types a discovery request asks for: "Repeater, Sensor".
String _nodeTypes(AppLocalizations l10n, int mask) => [
  for (final type in [advTypeChat, advTypeRepeater, advTypeRoom, advTypeSensor])
    if (mask & (1 << type) != 0) contactTypeLabel(l10n, type),
].join(', ');

/// A copy button named for what it copies ("Copy Path").
Widget _copyButton(BuildContext context, String name, String text) {
  final l10n = context.l10n;
  return IconButton(
    icon: const Icon(Icons.content_copy, size: 20),
    tooltip: l10n.packetsHeard_copyValue(name),
    onPressed: () {
      Clipboard.setData(ClipboardData(text: text));
      showDismissibleSnackBar(
        context,
        content: Text(l10n.packetsHeard_valueCopied(name)),
      );
    },
  );
}

/// Packets, the rate, duplicates and hops, over every packet shown.
class _Stats extends StatelessWidget {
  const _Stats({
    required this.data,
    required this.copiesOnly,
    required this.onCopies,
  });

  final _Data data;
  final bool copiesOnly;
  final VoidCallback onCopies;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final infos = data.infos;
    // Both tiles use the same span, at least a minute.
    final minutes = math.max(1.0, data.span.inSeconds / 60);
    final extra = infos.where((i) => i.number > 1).length;
    // Flood packets only: a direct packet carries the hops still to go.
    final hops = [
      for (final i in infos)
        if (i.packet.route case HeardRoute.flood || HeardRoute.zeroHop)
          i.packet.packet!.hopCount,
    ];
    return StatTileGrid(
      twoColumns: StatTileGrid.twoColumnsFor(context),
      tiles: [
        StatTile(
          icon: Icons.hearing,
          label: l10n.packetsHeard_packets,
          value: '${infos.length}',
          unit: minutes.round() < 60
              ? l10n.packetsHeard_inMinutes(minutes.round())
              : l10n.packetsHeard_inDuration(
                  compactDuration(l10n, Duration(minutes: minutes.round())),
                ),
        ),
        StatTile(
          icon: Icons.speed,
          label: l10n.packetsHeard_perMinute,
          value: (infos.length / minutes).toStringAsFixed(1),
          unit: l10n.packetsHeard_average,
        ),
        StatTile(
          icon: Icons.layers_outlined,
          label: l10n.packetsHeard_duplicates,
          value: '$extra',
          // Share of everything heard.
          unit: l10n.packetsHeard_duplicateShare(
            (extra * 100 / infos.length).round(),
            infos.length,
          ),
          onTap: onCopies,
          selected: copiesOnly,
          hint: l10n.packetsHeard_duplicatesHint,
        ),
        StatTile(
          icon: Icons.route,
          label: l10n.packetsHeard_averageHops,
          value: hops.isEmpty
              ? l10n.common_notAvailable
              : (hops.reduce((a, b) => a + b) / hops.length).toStringAsFixed(1),
          unit: hops.isEmpty
              ? null
              : l10n.packetsHeard_maxHops(hops.reduce(math.max)),
        ),
      ],
    );
  }
}

/// A bar of the packet types heard, with a legend; tapping a type shows
/// only its packets.
class _TypeCard extends StatelessWidget {
  const _TypeCard({
    required this.counts,
    required this.selected,
    required this.onSelect,
  });

  final Map<int, int> counts;
  final int? selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final total = counts.values.fold(0, (a, b) => a + b);
    // Only the swatches fade when another type is picked; the text keeps
    // its contrast.
    Color color(int type) => readableAccent(
      _typeColor(scheme, type),
      scheme.surfaceContainerLow,
      minContrast: 3,
    ).withValues(alpha: selected == null || selected == type ? 1 : 0.35);

    return MeshCard(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 0),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            children: [
              Text(
                l10n.packetsHeard_types.toUpperCase(),
                style: MeshTheme.accentLabel(
                  color: scheme.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
              Text(
                l10n.packetsHeard_tapToFilter,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          // The legend below is the accessible way to pick a type.
          ExcludeSemantics(
            child: LayoutBuilder(
              builder: (context, constraints) => GestureDetector(
                onTapUp: (details) {
                  var at =
                      details.localPosition.dx / constraints.maxWidth * total;
                  for (final MapEntry(:key, :value) in counts.entries) {
                    at -= value;
                    if (at < 0) return onSelect(key);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: SizedBox(
                      height: 12,
                      child: Row(
                        children: [
                          for (final (i, MapEntry(:key, :value))
                              in counts.entries.indexed) ...[
                            if (i > 0) const SizedBox(width: 2),
                            Expanded(
                              flex: value,
                              child: ColoredBox(
                                color: color(key),
                                child: const SizedBox.expand(),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Wrap(
            spacing: 4,
            children: [
              for (final MapEntry(:key, :value) in counts.entries)
                Semantics(
                  container: true,
                  button: true,
                  selected: selected == key,
                  label:
                      '${_typeName(l10n, key)}, '
                      '${l10n.radioStats_packetCount(value)}',
                  child: InkWell(
                    onTap: () => onSelect(key),
                    borderRadius: BorderRadius.circular(MeshRadii.sm),
                    child: ExcludeSemantics(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  color: color(key),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                _typeCode(l10n, key),
                                style:
                                    MeshTheme.mono(
                                      fontSize: 12,
                                      fontWeight: selected == key
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: selected == null || selected == key
                                          ? scheme.onSurface
                                          : scheme.onSurfaceVariant,
                                    ).copyWith(
                                      decoration: selected == key
                                          ? TextDecoration.underline
                                          : null,
                                      // The dark theme's text styles carry
                                      // the surface as the line colour.
                                      decorationColor: scheme.onSurface,
                                    ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '$value',
                                style: MeshTheme.mono(
                                  fontSize: 12,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A small rounded label: a mark ("Yours"), a channel or a copy mark.
class _Pill extends StatelessWidget {
  const _Pill(
    this.text, {
    required this.background,
    this.color,
    this.radius = MeshRadii.pill,
    this.mono = false,
    this.semanticsLabel,
    this.icon,
  });

  final String text;

  /// The card it sits on, for the text's contrast.
  final Color background;

  /// Tints the pill; null keeps it neutral.
  final Color? color;
  final double radius;
  final bool mono;
  final String? semanticsLabel;

  /// Shown instead of [text], which screen readers then read.
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = this.color;
    final fill = color?.withValues(alpha: 0.14);
    final ink = color == null
        ? scheme.onSurfaceVariant
        : readableAccent(color, Color.alphaBlend(fill!, background));
    final style = mono
        ? MeshTheme.mono(fontSize: 12, fontWeight: FontWeight.w600, color: ink)
        : TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: ink);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: color?.withValues(alpha: 0.5) ?? scheme.outlineVariant,
        ),
      ),
      child: icon == null
          ? Text(text, style: style, semanticsLabel: semanticsLabel)
          : Icon(icon, size: 14, color: ink, semanticLabel: text),
    );
  }
}

/// A repeater ID; [last] marks the one that passed a flood packet to you.
class _Hop extends StatelessWidget {
  const _Hop(this.id, {this.last = false});

  final String id;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final fill = scheme.surfaceContainerHighest;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(MeshRadii.xs),
        border: Border.all(
          color: last
              ? scheme.primary.withValues(alpha: 0.6)
              : scheme.outlineVariant,
        ),
      ),
      child: Text(
        id,
        style: MeshTheme.mono(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: last ? readableAccent(scheme.primary, fill) : scheme.onSurface,
        ),
      ),
    );
  }
}

/// What a packet carries, for line 2 of its card: marks first, then the
/// message or a one-line summary. [fill] is the card it sits on.
List<InlineSpan> _content(BuildContext context, _Info info, Color fill) {
  final l10n = context.l10n;
  final scheme = Theme.of(context).colorScheme;
  final p = info.packet;
  final spans = <InlineSpan>[];
  // Text.rich scales its widget spans with the text, so the pills inside
  // must not scale again.
  void widget(Widget child, {double gap = 6}) => spans.add(
    WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: MediaQuery.withNoTextScaling(
        child: Padding(
          padding: EdgeInsets.only(right: gap),
          child: child,
        ),
      ),
    ),
  );
  void pill(String text, [Color? color]) =>
      widget(_Pill(text, background: fill, color: color));
  void text(String s) => spans.add(TextSpan(text: s));
  void mono(String s) =>
      spans.add(TextSpan(text: s, style: MeshTheme.mono(fontSize: 13)));
  void sep() => text(' · ');
  // Read as a pause, not as an arrow.
  void arrow() => spans.add(const TextSpan(text: ' › ', semanticsLabel: ', '));
  void lock() => widget(
    Icon(
      Icons.lock_outline,
      size: 14,
      color: scheme.onSurfaceVariant,
      semanticLabel: l10n.packetsHeard_encrypted,
    ),
    gap: 3,
  );
  void id(List<int> bytes, bool you) =>
      you ? text(l10n.pathTrace_you) : mono(PathHelper.formatHopHex(bytes));
  void bytes(Uint8List b) {
    mono(b.take(8).map(PathHelper.hopHex).join(' '));
    if (b.length > 8) text(' …');
    sep();
    text(l10n.packetsHeard_byteCount(b.length));
  }

  if (info.yours) pill(l10n.packetsHeard_markYours, scheme.primary);
  if (info.yourScan) pill(l10n.packetsHeard_markYourScan, scheme.primary);
  if (info.isNew) pill(l10n.packetsHeard_markNew);
  if (p.signatureValid == false) {
    pill(l10n.packetsHeard_markBadSignature, scheme.error);
  }
  if (info.read.channel?.compressed ?? false) {
    widget(
      _Pill(
        l10n.messageMeta_smazCompressed,
        background: fill,
        icon: Icons.compress,
      ),
    );
  }

  final read = info.read.channel;
  switch (p.type) {
    case payloadTypeGRPTXT || payloadTypeGRPDATA when read == null:
      final hash = p.channelHash;
      if (hash == null) {
        bytes(p.payload);
        break;
      }
      lock();
      text(l10n.packetsHeard_channelHash(PathHelper.hopHex(hash)));
      sep();
      text(l10n.packetsHeard_byteCount(p.encryptedSize!));
    case payloadTypeGRPTXT:
      if (read!.text == null) {
        text(read.channel.name);
        break;
      }
      widget(_Pill(read.channel.name, background: fill, radius: MeshRadii.xs));
      final style = TextStyle(color: scheme.onSurface);
      if (read.sender != null) {
        spans.add(
          TextSpan(
            text: '${read.sender}: ',
            style: style.copyWith(fontWeight: FontWeight.w600),
          ),
        );
      }
      spans.add(TextSpan(text: read.text, style: style));
    case payloadTypeGRPDATA:
      text(read!.channel.name);
      final picture = info.read.picture;
      final type = read.dataType;
      if (picture != null) {
        final sender = _hex(picture.senderPrefix, 4);
        sep();
        text(
          picture.isParity
              ? l10n.packetsHeard_pictureRepairPart(sender)
              : l10n.packetsHeard_picturePart(
                  sender,
                  picture.index + 1,
                  picture.total,
                ),
        );
      } else if (type != null &&
          (type == dataTypeAeicImage || isMcoimgChannelDataType(type))) {
        sep();
        text(l10n.packetsHeard_picture);
      } else if (type != null) {
        sep();
        text(l10n.packetsHeard_dataType(_hex(type, 4)));
        sep();
        text(l10n.packetsHeard_byteCount(read.data?.length ?? 0));
      }
    case payloadTypeADVERT when p.advert != null:
      final advert = p.advert!;
      text('${contactTypeLabel(l10n, advert.type)} ');
      mono(PathHelper.formatHopHex(advert.publicKey.take(4).toList()));
      if (info.name case final name?) text(' ($name)');
    case _ when p.addresses != null:
      final a = p.addresses!;
      id(a.from.take(4).toList(), info.yours);
      arrow();
      id([a.to], info.toYou);
      sep();
      lock();
      text(l10n.packetsHeard_byteCount(p.encryptedSize!));
    case payloadTypeACK || payloadTypeMULTIPART when p.ackCode != null:
      if (info.ownAck) {
        widget(
          Icon(
            Icons.done_all,
            size: 14,
            color: readableAccent(scheme.primary, fill, minContrast: 3),
          ),
          gap: 3,
        );
        text(l10n.packetsHeard_confirmsYours);
        sep();
      }
      if (p.multipart case final m?) {
        text('${_typeName(l10n, m.innerType)} ');
        mono(_hex(p.ackCode!));
        sep();
        text(l10n.packetsHeard_moreParts(m.remaining));
      } else {
        mono(_hex(p.ackCode!));
      }
    case payloadTypeMULTIPART when p.multipart != null:
      final m = p.multipart!;
      text(_typeName(l10n, m.innerType));
      sep();
      text(l10n.packetsHeard_moreParts(m.remaining));
    case payloadTypeTRACE when p.trace != null:
      final trace = p.trace!;
      final route = trace.route;
      final shown = route.length <= 3
          ? [for (var i = 0; i < route.length; i++) i]
          : [0, -1, route.length - 1];
      for (final (n, i) in shown.indexed) {
        if (n > 0) arrow();
        if (i < 0) {
          spans.add(
            TextSpan(
              text: '…',
              semanticsLabel: l10n.packetsHeard_moreHops(route.length - 2),
            ),
          );
          continue;
        }
        mono(PathHelper.formatHopHex(route[i]));
        if (i < trace.snrs.length) {
          final snr = trace.snrs[i];
          spans.add(
            TextSpan(
              text: ' ${snr.toStringAsFixed(1)}',
              semanticsLabel:
                  ' ${l10n.packetsHeard_snrLabel(snr.toStringAsFixed(1))}',
              style: MeshTheme.mono(
                fontSize: 12,
                color: readableAccent(
                  MeshTheme.snrColor(snr, blocked: false),
                  fill,
                ),
              ),
            ),
          );
        }
      }
      if (route.isNotEmpty) sep();
      text(
        trace.done
            ? l10n.packetsHeard_traceDone
            : l10n.packetsHeard_traceProgress(trace.snrs.length, route.length),
      );
    case payloadTypeCONTROL when p.discoverRequest != null:
      final request = p.discoverRequest!;
      text(l10n.packetsHeard_discoverRequest);
      final types = _nodeTypes(l10n, request.typeFilter);
      if (types.isNotEmpty) {
        sep();
        text(types);
      }
      sep();
      text(l10n.packetsHeard_tag(_hex(request.tag)));
    case payloadTypeCONTROL when p.discoverAnswer != null:
      final answer = p.discoverAnswer!;
      text(l10n.packetsHeard_discoverAnswer);
      sep();
      text('${contactTypeLabel(l10n, answer.nodeType)} ');
      mono(PathHelper.formatHopHex(answer.key.take(4).toList()));
      if (info.name case final name?) text(' ($name)');
      if (info.yourScan) {
        sep();
        text(l10n.packetsHeard_heardYouAt(_db(l10n, answer.snr)));
      }
    case HeardPacket.unreadable:
      bytes(p.entry.payload);
    default:
      bytes(p.payload);
  }
  return spans;
}

/// "2 hops" for a flood (from the path length byte), "Direct · 2 hops to go"
/// for a direct packet. A direct trace's path holds SNRs, so what it has to
/// go comes from its route.
String _routeWord(AppLocalizations l10n, HeardPacket p) {
  if (p.route != HeardRoute.direct) {
    return l10n.chat_hopsCount(p.packet?.hopCount ?? 0);
  }
  final trace = p.trace;
  final toGo = trace == null
      ? p.hops.length
      : math.max(0, trace.route.length - trace.snrs.length);
  return '${l10n.channelPath_directPath} · ${l10n.packetsHeard_hopsToGo(toGo)}';
}

/// "region lisboa", or what the codes say ("Unknown region").
String _regionLabel(AppLocalizations l10n, _Read read) => read.region == null
    ? read.regionName(l10n)
    : l10n.packetsHeard_regionNamed(read.region!);

/// Line 3 of a card: the route with its IDs, the region and the RSSI.
Widget _routeLine(BuildContext context, _Info info) {
  final l10n = context.l10n;
  final scheme = Theme.of(context).colorScheme;
  final p = info.packet;
  final style = Theme.of(
    context,
  ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant);
  final rssi = Text(
    l10n.packetsHeard_dbm(p.entry.rssi),
    semanticsLabel: l10n.packetsHeard_rssiLabel(p.entry.rssi),
    style: MeshTheme.mono(fontSize: 12, color: scheme.onSurfaceVariant),
  );
  final route = p.route;
  final hops = p.hops;
  final flood = route == HeardRoute.flood;
  Widget arrow() => ExcludeSemantics(child: Text('›', style: style));
  Widget hop(int i) => _Hop(
    PathHelper.formatHopHex(hops[i]),
    last: flood && i == hops.length - 1,
  );
  // The route keeps its own spacing; the parts wrap with no indent.
  return Wrap(
    spacing: 8,
    runSpacing: 4,
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      if (route != null)
        Wrap(
          spacing: 4,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(_routeWord(l10n, p), style: style),
            if (hops.length <= 3)
              for (var i = 0; i < hops.length; i++) ...[
                if (i > 0) arrow(),
                hop(i),
              ]
            else ...[
              hop(0),
              arrow(),
              Text(
                '…',
                semanticsLabel: l10n.packetsHeard_moreHops(hops.length - 2),
                style: style?.copyWith(fontWeight: FontWeight.w600),
              ),
              arrow(),
              hop(hops.length - 1),
            ],
          ],
        ),
      if (p.transportCode != null)
        Semantics(
          label: _regionLabel(l10n, info.read),
          excludeSemantics: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.public, size: 14, color: scheme.onSurfaceVariant),
              const SizedBox(width: 3),
              Flexible(child: Text(info.read.regionName(l10n), style: style)),
            ],
          ),
        ),
      rssi,
    ],
  );
}

/// The first copy heard of a packet (or the oldest one kept) as a full card,
/// or a later copy as a compact one.
class _PacketCard extends StatelessWidget {
  const _PacketCard({
    required this.info,
    required this.open,
    required this.bytesOpen,
    required this.onToggle,
    required this.onToggleBytes,
  });

  final _Info info;
  final bool open;
  final bool bytesOpen;
  final VoidCallback onToggle;
  final VoidCallback onToggleBytes;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final large = MediaQuery.textScalerOf(context).scale(1) >= 1.5;
    final p = info.packet;
    final later = info.lead != null;
    final fill = open
        ? scheme.surfaceContainerHigh
        : scheme.surfaceContainerLow;

    final snr = p.entry.snr;
    final signal = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SignalBars(snr: snr),
        const SizedBox(width: 4),
        Text(
          _db(l10n, snr),
          semanticsLabel: l10n.packetsHeard_snrLabel(snr.toStringAsFixed(1)),
          style: MeshTheme.mono(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
    final chevron = ExcludeSemantics(
      child: Icon(
        open ? Icons.expand_less : Icons.expand_more,
        size: 20,
        color: scheme.onSurfaceVariant,
      ),
    );

    final Widget header;
    if (later) {
      // A later copy: which one, how long after the lead and through which
      // repeater, linked to the lead under it.
      final lead = info.lead!;
      final after = l10n.packetsHeard_after(
        compactDuration(l10n, p.time.difference(lead.packet.time)),
      );
      // One line; at large text the parts wrap instead of being cut.
      final label = Text(
        '${l10n.packetsHeard_copyNumber(info.number)} · $after',
        semanticsLabel:
            '${l10n.packetsHeard_duplicateNumber(info.number)} · $after',
        maxLines: large ? null : 1,
        overflow: large ? null : TextOverflow.ellipsis,
        style: MeshTheme.mono(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: scheme.onSurface,
        ),
      );
      final muted = theme.textTheme.bodySmall?.copyWith(
        color: scheme.onSurfaceVariant,
      );
      final lastHop = p.route == HeardRoute.flood ? p.hops.lastOrNull : null;
      final route = Text(
        _routeWord(l10n, p),
        maxLines: large ? null : 1,
        overflow: large ? null : TextOverflow.ellipsis,
        style: muted,
      );
      // "via" and its ID stay together.
      final via = lastHop == null
          ? null
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.packetsHeard_via, style: muted),
                const SizedBox(width: 6),
                _Hop(PathHelper.formatHopHex(lastHop), last: true),
              ],
            );
      header = ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 6, 8, 6),
          child: Row(
            children: [
              Expanded(
                child: large
                    ? Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [label, via ?? route, signal],
                      )
                    // The label gives way first.
                    : Row(
                        children: [
                          Flexible(child: label),
                          const SizedBox(width: 6),
                          via ?? Flexible(child: route),
                        ],
                      ),
              ),
              if (!large) ...[const SizedBox(width: 6), signal],
              const SizedBox(width: 4),
              chevron,
            ],
          ),
        ),
      );
    } else {
      final today = isSameChatDay(p.time, DateTime.now());
      // Kept packets from another day show it, short.
      final timeText = [
        if (!today)
          DateFormat.MMMd(
            Localizations.localeOf(context).toString(),
          ).format(p.time),
        formatChatTimeWithSeconds(context, p.time),
      ].join(' ');
      final timeStyle = MeshTheme.mono(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: scheme.onSurfaceVariant,
      );
      final time = Text(timeText, style: timeStyle);
      final typeText = _typeName(l10n, p.type);
      final typeStyle = theme.textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: readableAccent(_typeColor(scheme, p.type), fill),
      );
      final type = Text(typeText, style: typeStyle);
      // Time and signal stay on line 1; the type wraps under itself, or
      // goes under them when not even its longest word fits.
      final line1 = large
          ? Wrap(
              spacing: 8,
              runSpacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [time, type, signal],
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final scaler = MediaQuery.textScalerOf(context);
                double width(String text, TextStyle? style) {
                  final painter = TextPainter(
                    text: TextSpan(text: text, style: style),
                    textDirection: Directionality.of(context),
                    textScaler: scaler,
                  )..layout();
                  final w = painter.width;
                  painter.dispose();
                  return w;
                }

                final rest =
                    width(timeText, timeStyle) +
                    8 +
                    6 +
                    20 +
                    4 +
                    width(
                      _db(l10n, snr),
                      MeshTheme.mono(fontSize: 13, fontWeight: FontWeight.w500),
                    );
                final word = typeText
                    .split(' ')
                    .map((w) => width(w, typeStyle))
                    .reduce(math.max);
                if (constraints.maxWidth - rest >= word) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      time,
                      const SizedBox(width: 8),
                      Expanded(child: type),
                      const SizedBox(width: 6),
                      signal,
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: time),
                        const SizedBox(width: 6),
                        signal,
                      ],
                    ),
                    const SizedBox(height: 2),
                    type,
                  ],
                );
              },
            );
      header = Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 8, 8),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(padding: const EdgeInsets.only(right: 4), child: line1),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Text.rich(
                    TextSpan(children: _content(context, info, fill)),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                // Room on the right for the chevron; the copy mark ends
                // the line.
                Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(child: _routeLine(context, info)),
                      if (info.of > 1) ...[
                        const SizedBox(width: 6),
                        _Pill(
                          l10n.packetsHeard_copyMark(info.number, info.of),
                          background: fill,
                          color: info.number == 1 ? scheme.primary : null,
                          mono: true,
                          semanticsLabel: l10n.packetsHeard_heardOf(
                            info.number,
                            info.of,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            Positioned(right: 0, bottom: 0, child: chevron),
          ],
        ),
      );
    }

    return Padding(
      padding: later
          ? const EdgeInsets.fromLTRB(44, 4, 16, 4)
          : const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Material(
        color: fill,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MeshRadii.md),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MergeSemantics(
              child: Semantics(
                button: true,
                expanded: open,
                child: InkWell(onTap: onToggle, child: header),
              ),
            ),
            if (open)
              // A tap on the details closes the card too; their buttons
              // take their own taps.
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                excludeFromSemantics: true,
                onTap: onToggle,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: _Details(
                    info: info,
                    bytesOpen: bytesOpen,
                    onToggleBytes: onToggleBytes,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// A later copy with the line that links it down to the first copy.
class _CopyLink extends StatelessWidget {
  const _CopyLink(this.info, this.card);

  final _Info info;
  final Widget card;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _LinkPainter(
        top: info.topCopy,
        color: Theme.of(context).colorScheme.outline,
      ),
      child: card,
    );
  }
}

class _LinkPainter extends CustomPainter {
  _LinkPainter({required this.top, required this.color});

  /// The newest copy: the line starts at its middle.
  final bool top;
  final Color color;

  static const double _x = 28;
  static const double _card = 44;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2;
    // The middle of a closed copy card, or of an open one's header row.
    final y = math.min(size.height / 2, 28.0);
    // On through the 4 px gap above the next card (a copy or the lead).
    canvas.drawLine(
      Offset(_x, top ? y : 0),
      Offset(_x, size.height + 4),
      paint,
    );
    canvas.drawLine(Offset(_x, y), Offset(_card, y), paint);
  }

  @override
  bool shouldRepaint(_LinkPainter old) => old.top != top || old.color != color;
}

/// An open card: what it carries (for a later copy), key and value lines,
/// the folded bytes and the actions.
class _Details extends StatelessWidget {
  const _Details({
    required this.info,
    required this.bytesOpen,
    required this.onToggleBytes,
  });

  final _Info info;
  final bool bytesOpen;
  final VoidCallback onToggleBytes;

  void _openChat(BuildContext context, Channel channel) {
    final connector = context.read<MeshCoreConnector>();
    final unread = connector.getUnreadCountForChannelIndex(channel.index);
    connector.markChannelRead(channel.index);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ChannelChatScreen(channel: channel, initialUnreadCount: unread),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final connector = context.read<MeshCoreConnector>();
    final large = MediaQuery.textScalerOf(context).scale(1) >= 1.5;
    final p = info.packet;
    final read = info.read.channel;
    final rows = <(String, Widget)>[];
    final valueStyle = theme.textTheme.bodyMedium;
    final monoStyle = MeshTheme.mono(fontSize: 12, color: scheme.onSurface);
    void kv(String key, String value, {bool mono = false}) =>
        rows.add((key, Text(value, style: mono ? monoStyle : valueStyle)));
    void copyable(String key, Widget value, String text) => rows.add((
      key,
      Row(
        children: [
          Expanded(child: value),
          _copyButton(context, key, text),
        ],
      ),
    ));

    kv(l10n.packetsHeard_time, _time(context, p.time));

    final route = p.route;
    final hops = p.hops;
    if (hops.isNotEmpty) {
      final flood = route == HeardRoute.flood;
      copyable(
        l10n.packetsHeard_path,
        Wrap(
          spacing: 4,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            for (var i = 0; i < hops.length; i++)
              _Hop(
                PathHelper.formatHopHex(hops[i]),
                last: flood && i == hops.length - 1,
              ),
            if (flood)
              Text(
                l10n.pathTrace_you,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: scheme.onSurfaceVariant,
                ),
              ),
          ],
        ),
        hops.map(PathHelper.formatHopHex).join(','),
      );
    } else if (route == HeardRoute.zeroHop ||
        route == HeardRoute.directZeroHop) {
      kv(l10n.packetsHeard_path, l10n.packetsHeard_pathZeroHop);
    }

    if (route != null) {
      kv(
        l10n.packetsHeard_route,
        [
          switch (route) {
            HeardRoute.flood || HeardRoute.zeroHop =>
              '${l10n.channelPath_floodPath} · ${_routeWord(l10n, p)}',
            HeardRoute.directZeroHop =>
              '${l10n.channelPath_directPath} · ${l10n.chat_hopsCount(0)}',
            HeardRoute.direct => _routeWord(l10n, p),
          },
          if (p.transportCode != null)
            _regionLabel(l10n, info.read)
          else if (p.packet!.isFlood)
            l10n.packetsHeard_allRegions,
        ].join(' · '),
      );
    }

    final slot = RadioStatsHistory.slotIndex(p.time);
    final noise = connector.radioStatsHistory
        .window()
        .where((s) => s?.index == slot)
        .firstOrNull
        ?.noiseFloorDbm;
    kv(
      l10n.packetsHeard_signal,
      [
        l10n.packetsHeard_signalValue(
          p.entry.snr.toStringAsFixed(1),
          p.entry.rssi,
        ),
        if (noise != null) l10n.packetsHeard_noiseFloor(noise),
      ].join(' · '),
    );

    final lead = info.lead;
    if (lead != null && lead.number == 1) {
      final leadHop = lead.packet.route == HeardRoute.flood
          ? lead.packet.hops.lastOrNull
          : null;
      rows.add((
        l10n.packetsHeard_firstHeard,
        Wrap(
          spacing: 6,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              formatChatTimeWithSeconds(context, lead.packet.time),
              style: monoStyle,
            ),
            if (leadHop != null)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.packetsHeard_via, style: valueStyle),
                  const SizedBox(width: 6),
                  _Hop(PathHelper.formatHopHex(leadHop), last: true),
                ],
              )
            else
              Text(_routeWord(l10n, lead.packet), style: valueStyle),
            Text(
              _db(l10n, lead.entry.snr),
              semanticsLabel: l10n.packetsHeard_snrLabel(
                lead.entry.snr.toStringAsFixed(1),
              ),
              style: monoStyle,
            ),
          ],
        ),
      ));
    }

    if (read?.sentAt case final sentAt?) {
      kv(l10n.packetsHeard_sentAt, _time(context, sentAt));
    }
    if (read?.compressed ?? false) {
      kv(l10n.packetsHeard_compression, l10n.packetsHeard_smaz);
    }

    if (info.name case final name?) kv(l10n.packetsHeard_name, name);
    if (p.advert case final advert?) {
      final key = pubKeyToHex(advert.publicKey).toUpperCase();
      copyable(l10n.packetsHeard_key, Text(key, style: monoStyle), key);
      final lat = advert.latitude;
      final lon = advert.longitude;
      kv(
        l10n.packetsHeard_location,
        lat == null || lon == null
            ? l10n.packetsHeard_locationNotShared
            : '${lat.toStringAsFixed(5)}, ${lon.toStringAsFixed(5)}',
      );
      kv(l10n.packetsHeard_signedAt, _time(context, advert.signedAt));
    } else if (p.type == payloadTypeANONREQ && p.addresses != null) {
      final key = PathHelper.formatHopHex(p.addresses!.from);
      copyable(l10n.packetsHeard_key, Text(key, style: monoStyle), key);
    } else if (p.discoverAnswer case final answer?) {
      final key = PathHelper.formatHopHex(answer.key);
      copyable(l10n.packetsHeard_key, Text(key, style: monoStyle), key);
    } else if (p.trace case final trace? when trace.snrs.isNotEmpty) {
      kv(
        l10n.packetsHeard_snrPerHop,
        [
          for (var i = 0; i < trace.snrs.length; i++)
            [
              if (i < trace.route.length)
                PathHelper.formatHopHex(trace.route[i]),
              _db(l10n, trace.snrs[i]),
            ].join(' '),
        ].join(' › '),
      );
    }

    if (p.hash case final hash?) {
      copyable(
        l10n.packetsHeard_hash,
        Text(hash.toUpperCase(), style: monoStyle),
        hash.toUpperCase(),
      );
    }

    final actions = <Widget>[];
    Widget action(IconData icon, String label, VoidCallback onPressed) =>
        TextButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 18),
          label: Text(label),
        );
    if (read != null) {
      actions.add(
        action(
          Icons.forum_outlined,
          l10n.contacts_openChat,
          () => _openChat(context, read.channel),
        ),
      );
    }
    if (p.advert case final advert?) {
      final hex = pubKeyToHex(advert.publicKey);
      final contact = connector.allContacts
          .where((c) => c.publicKeyHex == hex)
          .firstOrNull;
      if (contact != null) {
        actions.add(
          action(
            Icons.person_outline,
            l10n.packetsHeard_openContact,
            () => showNodeInfoSheet(context, contact),
          ),
        );
      }
    }
    if (route == HeardRoute.flood && hops.isNotEmpty) {
      // Draws the recorded path; unlike the path trace map, sends nothing.
      actions.add(
        action(
          Icons.map_outlined,
          l10n.packetsHeard_viewPath,
          () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChannelMessagePathMapScreen(
                message: ChannelMessage(
                  senderName: read?.sender ?? p.advert?.name ?? '',
                  text: '',
                  timestamp: p.time,
                  isOutgoing: false,
                  pathLength: hops.length,
                  pathHashWidth: p.packet!.pathHashWidth,
                  pathBytes: p.packet!.pathBytes,
                ),
                channelMessage: true,
                idsOnly: true,
              ),
            ),
          ),
        ),
      );
    }

    final keyStyle = valueStyle?.copyWith(color: scheme.onSurfaceVariant);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (info.lead != null)
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 8),
            child: Text.rich(
              TextSpan(
                children: _content(context, info, scheme.surfaceContainerHigh),
              ),
              style: valueStyle?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ),
        if (large)
          for (final (key, value) in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(key, style: keyStyle),
                  value,
                ],
              ),
            )
        else
          Table(
            columnWidths: const {
              0: IntrinsicColumnWidth(),
              1: FlexColumnWidth(),
            },
            defaultVerticalAlignment: TableCellVerticalAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              for (final (key, value) in rows)
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12, bottom: 4),
                      child: Text(key, style: keyStyle),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: value,
                    ),
                  ],
                ),
            ],
          ),
        _Bytes(info: info, open: bytesOpen, onToggle: onToggleBytes),
        if (actions.isNotEmpty)
          Transform.translate(
            offset: const Offset(-12, 0),
            child: Wrap(spacing: 4, children: actions),
          ),
      ],
    );
  }
}

/// Every byte of the packet, folded: open, a hex dump coloured by field and
/// a table of the fields with what each means.
class _Bytes extends StatelessWidget {
  const _Bytes({
    required this.info,
    required this.open,
    required this.onToggle,
  });

  final _Info info;
  final bool open;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final c = context.read<MeshCoreConnector>();
    final bytes = info.entry.payload;
    final size = bytes.length;

    // Estimated airtime with the radio's settings, when they are known.
    String? air;
    String? spokenAir;
    final cr = c.currentCr == null ? null : normalizeCodingRate(c.currentCr!);
    if (areLoRaParamsValid(
      spreadingFactor: c.currentSf,
      bandwidthHz: c.currentBwHz,
      codingRate: cr,
    )) {
      final ms =
          loraTimeOnAir(
            payloadBytes: size,
            spreadingFactor: c.currentSf!,
            bandwidthHz: c.currentBwHz!,
            codingRate: cr!,
          ).inMicroseconds /
          1000;
      final seconds = (ms / 1000).toStringAsFixed(1);
      air = ms < 1000
          ? l10n.packetsHeard_ms(ms.round())
          : l10n.packetsHeard_seconds(seconds);
      spokenAir = ms < 1000
          ? l10n.packetsHeard_airtimeMs(ms.round())
          : l10n.packetsHeard_airtimeSeconds(seconds);
    }

    final head = Semantics(
      container: true,
      button: true,
      expanded: open,
      label: [
        l10n.packetsHeard_bytes,
        l10n.packetsHeard_sizeBytes(size),
        ?spokenAir,
      ].join(', '),
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(MeshRadii.sm),
        child: ExcludeSemantics(
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Row(
              children: [
                Text(
                  l10n.packetsHeard_bytes,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    [l10n.packetsHeard_byteCount(size), ?air].join(' · '),
                    textAlign: TextAlign.end,
                    style: MeshTheme.mono(
                      fontSize: 12,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                // Lines up with the card's own chevron, 8 from its edge
                // (the details have 12).
                Transform.translate(
                  offset: const Offset(4, 0),
                  child: Icon(
                    open ? Icons.expand_less : Icons.expand_more,
                    size: 20,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!open) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [const Divider(height: 9), head],
      );
    }

    final fields = info.packet.fields;
    Color fieldColor(HeardFieldKind kind) => switch (kind) {
      HeardFieldKind.header => scheme.primary,
      HeardFieldKind.transportCodes ||
      HeardFieldKind.destination ||
      HeardFieldKind.source ||
      HeardFieldKind.senderKey ||
      HeardFieldKind.channelHash ||
      HeardFieldKind.publicKey ||
      HeardFieldKind.key => scheme.secondary,
      HeardFieldKind.pathLength ||
      HeardFieldKind.path ||
      HeardFieldKind.snrs ||
      HeardFieldKind.traceRoute => scheme.tertiary,
      // Bytes that can't be read stand apart from the plain values.
      HeardFieldKind.mac ||
      HeardFieldKind.encrypted ||
      HeardFieldKind.signature ||
      HeardFieldKind.authCode ||
      HeardFieldKind.data => scheme.outline,
      _ => scheme.onSurface,
    };
    // The same colour in the dump and the table, readable on both.
    final colors = {
      for (final f in fields)
        f.kind: readableAccent(
          readableAccent(fieldColor(f.kind), scheme.surface),
          scheme.surfaceContainerLow,
        ),
    };
    final byteColor = <Color>[
      for (final f in fields)
        for (var i = f.start; i < f.end; i++) colors[f.kind]!,
    ];
    final dumpStyle = MeshTheme.mono(fontSize: 12, color: scheme.onSurface);

    final dump = ExcludeSemantics(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border.all(color: scheme.outlineVariant),
          borderRadius: BorderRadius.circular(MeshRadii.sm),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // As many bytes a line as fit: 8, else 4, else 2.
            final painter = TextPainter(
              text: TextSpan(text: '0', style: dumpStyle),
              textDirection: TextDirection.ltr,
              textScaler: MediaQuery.textScalerOf(context),
            )..layout();
            final char = painter.width;
            painter.dispose();
            final perLine = [8, 4, 2].firstWhere(
              (n) => (4 + n * 3) * char <= constraints.maxWidth,
              orElse: () => 1,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var at = 0; at < size; at += perLine)
                  Text.rich(
                    TextSpan(
                      style: dumpStyle,
                      children: [
                        TextSpan(
                          text: '${PathHelper.hopHex(at)}  ',
                          style: TextStyle(color: scheme.onSurfaceVariant),
                        ),
                        for (var i = at; i < math.min(size, at + perLine); i++)
                          TextSpan(
                            text:
                                '${PathHelper.hopHex(bytes[i])}'
                                '${i % 4 == 3 && i + 1 < at + perLine ? '  ' : ' '}',
                            style: TextStyle(color: byteColor[i]),
                          ),
                      ],
                    ),
                    softWrap: false,
                  ),
              ],
            );
          },
        ),
      ),
    );

    final table = Container(
      margin: const EdgeInsets.only(top: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        border: Border.all(color: scheme.outlineVariant),
        borderRadius: BorderRadius.circular(MeshRadii.sm),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, f) in fields.indexed) ...[
            if (i > 0) const Divider(height: 1),
            _FieldRow(info: info, field: f, color: colors[f.kind]!),
          ],
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 9),
        head,
        dump,
        table,
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(
            onPressed: () {
              Clipboard.setData(
                ClipboardData(text: bytes.map(PathHelper.hopHex).join()),
              );
              showDismissibleSnackBar(
                context,
                content: Text(l10n.packetsHeard_bytesCopied),
              );
            },
            icon: const Icon(Icons.content_copy, size: 18),
            label: Text(l10n.packetsHeard_copyAll),
          ),
        ),
      ],
    );
  }
}

/// One field of the byte table: its name, its bytes, what it means and a
/// copy button.
class _FieldRow extends StatelessWidget {
  const _FieldRow({
    required this.info,
    required this.field,
    required this.color,
  });

  final _Info info;
  final HeardField field;
  final Color color;

  String _meaning(BuildContext context) {
    final l10n = context.l10n;
    final p = info.packet;
    final bytes = Uint8List.sublistView(
      p.entry.payload,
      field.start,
      field.end,
    );
    final size = l10n.packetsHeard_sizeBytes(bytes.length);
    final u32 = bytes.length < 4
        ? null
        : ByteData.sublistView(bytes).getUint32(0, Endian.little);
    String code(int at) => _hex(bytes[at] | bytes[at + 1] << 8, 4);
    final packet = p.packet;
    switch (field.kind) {
      case HeardFieldKind.header:
        return l10n.packetsHeard_headerValue(
          l10n.packetsHeard_routeType(switch (packet!.routeType) {
            RawPacket.routeTransportFlood => 'transportFlood',
            RawPacket.routeFlood => 'flood',
            RawPacket.routeDirect => 'direct',
            _ => 'transportDirect',
          }),
          _typeName(l10n, p.type),
          packet.payloadVer + 1,
        );
      case HeardFieldKind.transportCodes:
        // The codes themselves: the first is a per-packet code from the
        // region's key, not a region number.
        return [code(0), code(2), info.read.regionName(l10n)].join(' · ');
      case HeardFieldKind.pathLength:
        return packet!.hopCount == 0
            ? l10n.chat_hopsCount(0)
            : l10n.packetsHeard_pathLengthValue(
                packet.hopCount,
                p.type == payloadTypeTRACE ? 1 : packet.pathHashWidth,
              );
      case HeardFieldKind.path:
        return p.hops.map(PathHelper.formatHopHex).join(' › ');
      case HeardFieldKind.snrs:
        return bytes.map((b) => _db(l10n, b.toSigned(8) / 4)).join(' › ');
      case HeardFieldKind.traceRoute:
        return p.trace?.route.map(PathHelper.formatHopHex).join(' › ') ?? size;
      case HeardFieldKind.destination:
        return info.toYou ? l10n.pathTrace_you : PathHelper.formatHopHex(bytes);
      case HeardFieldKind.source:
        return info.yours ? l10n.pathTrace_you : PathHelper.formatHopHex(bytes);
      case HeardFieldKind.senderKey:
      case HeardFieldKind.publicKey:
        return info.yours ? l10n.pathTrace_you : size;
      case HeardFieldKind.channelHash:
        return info.read.channel?.channel.name ??
            l10n.packetsHeard_otherChannel;
      case HeardFieldKind.encrypted:
        final read = info.read.channel;
        if (read == null) return size;
        return [
          size,
          l10n.packetsHeard_decrypted,
          if (read.compressed) l10n.messageMeta_smazCompressed,
        ].join(' · ');
      case HeardFieldKind.timestamp:
        return u32 == null
            ? size
            : _time(context, DateTime.fromMillisecondsSinceEpoch(u32 * 1000));
      case HeardFieldKind.signature:
        return switch (p.signatureValid) {
          true => l10n.packetsHeard_signatureValid,
          false => l10n.packetsHeard_markBadSignature,
          null => size,
        };
      case HeardFieldKind.flags:
        return contactTypeLabel(l10n, bytes[0] & 0x0F);
      case HeardFieldKind.location:
        final advert = p.advert;
        return advert?.latitude == null
            ? size
            : '${advert!.latitude!.toStringAsFixed(5)}, '
                  '${advert.longitude!.toStringAsFixed(5)}';
      case HeardFieldKind.name:
        return p.advert?.name ?? size;
      case HeardFieldKind.ackCode:
        if (u32 == null) return size;
        return [
          _hex(u32),
          if (info.ownAck) l10n.packetsHeard_confirmsYours,
        ].join(' · ');
      case HeardFieldKind.multipart:
        final m = p.multipart!;
        return '${_typeName(l10n, m.innerType)} · '
            '${l10n.packetsHeard_moreParts(m.remaining)}';
      case HeardFieldKind.tag:
        if (u32 == null) return size;
        return [
          _hex(u32),
          if (info.yours) l10n.packetsHeard_markYours,
          if (info.yourScan) l10n.packetsHeard_markYourScan,
        ].join(' · ');
      case HeardFieldKind.traceFlags:
        return l10n.packetsHeard_idBytes(1 << (bytes[0] & 0x03));
      case HeardFieldKind.controlType:
        if (p.discoverRequest != null) return l10n.packetsHeard_discoverRequest;
        if (p.discoverAnswer case final answer?) {
          return '${l10n.packetsHeard_discoverAnswer} · '
              '${contactTypeLabel(l10n, answer.nodeType)}';
        }
        return size;
      case HeardFieldKind.typeFilter:
        return _nodeTypes(l10n, bytes[0]);
      case HeardFieldKind.since:
        if (u32 == null) return size;
        return u32 == 0
            ? l10n.packetsHeard_sinceAny
            : _time(context, DateTime.fromMillisecondsSinceEpoch(u32 * 1000));
      case HeardFieldKind.snr:
        return _db(l10n, bytes[0].toSigned(8) / 4);
      case HeardFieldKind.mac:
      case HeardFieldKind.features:
      case HeardFieldKind.authCode:
      case HeardFieldKind.key:
      case HeardFieldKind.data:
        return size;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final bytes = info.entry.payload.sublist(field.start, field.end);
    final hex = bytes.map(PathHelper.hopHex);
    final name = l10n.packetsHeard_field(field.kind.name);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            child: Container(
              width: 4,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          Expanded(
            child: MergeSemantics(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '$name  ',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(
                            text: hex.length > 6
                                ? '${hex.take(6).join(' ')} …'
                                : hex.join(' '),
                            style: MeshTheme.mono(fontSize: 12, color: color),
                          ),
                        ],
                      ),
                      style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13),
                    ),
                    Text(
                      _meaning(context),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Center(child: _copyButton(context, name, hex.join())),
        ],
      ),
    );
  }
}
