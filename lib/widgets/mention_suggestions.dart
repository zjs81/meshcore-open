import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../helpers/mention_autocomplete.dart';
import '../l10n/l10n.dart';
import '../theme/mesh_theme.dart';
import 'mesh_ui.dart';

/// Builds the composer and, while an `@query` is active, the suggestion list
/// that belongs above it.
///
/// [builder] receives the list (null when hidden) and a callback that inserts
/// the highlighted nickname. The callback returns false when there is nothing
/// to insert, so Enter can send the message instead.
class MentionSuggestionHost extends StatefulWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final List<MentionCandidate> Function()? candidates;

  /// Same budget as the composer's byte limiter. A mention that would push
  /// the draft past this is left unapplied.
  final int maxBytes;
  final String Function(String)? encoder;
  final Widget Function(
    BuildContext context,
    Widget? suggestions,
    bool Function() acceptSelected,
  )
  builder;

  const MentionSuggestionHost({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.builder,
    required this.maxBytes,
    this.encoder,
    this.candidates,
  });

  @override
  State<MentionSuggestionHost> createState() => _MentionSuggestionHostState();
}

class _MentionSuggestionHostState extends State<MentionSuggestionHost> {
  final ScrollController _scroll = ScrollController();
  final List<GlobalKey> _rowKeys = [];
  List<MentionCandidate> _shown = const [];
  ActiveMention? _active;
  int _index = 0;
  String? _dismissedQuery;
  int? _dismissedStart;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
    widget.controller.addListener(_refresh);
    widget.focusNode.addListener(_refresh);
  }

  @override
  void didUpdateWidget(MentionSuggestionHost oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_refresh);
      widget.controller.addListener(_refresh);
    }
    if (oldWidget.focusNode != widget.focusNode) {
      oldWidget.focusNode.removeListener(_refresh);
      widget.focusNode.addListener(_refresh);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _refresh();
    });
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    widget.controller.removeListener(_refresh);
    widget.focusNode.removeListener(_refresh);
    _scroll.dispose();
    super.dispose();
  }

  void _refresh() {
    if (!mounted) return;
    final pool = widget.candidates;
    final mention = widget.focusNode.hasFocus
        ? activeMentionOf(widget.controller.value)
        : null;
    if (mention == null || pool == null) {
      _publish(const [], null);
      return;
    }
    if (_dismissedQuery == mention.query && _dismissedStart == mention.start) {
      _publish(const [], mention);
      return;
    }
    final ranked = rankMentionCandidates(pool(), mention.query);
    final queryChanged =
        _active?.query != mention.query || _active?.start != mention.start;
    _publish(ranked, mention, resetIndex: queryChanged);
  }

  void _publish(
    List<MentionCandidate> shown,
    ActiveMention? mention, {
    bool resetIndex = false,
  }) {
    final sameMention =
        _active?.start == mention?.start &&
        _active?.end == mention?.end &&
        _active?.query == mention?.query;
    final sameNames =
        shown.length == _shown.length && _sameNames(shown, _shown);
    final nextIndex = resetIndex ? 0 : (_index >= shown.length ? 0 : _index);
    if (sameMention && sameNames && nextIndex == _index) return;
    if (shown.isEmpty && _shown.isEmpty && mention == null && _active == null) {
      return;
    }
    setState(() {
      _shown = shown;
      _active = mention;
      _index = nextIndex;
      if (_rowKeys.length != shown.length) {
        _rowKeys
          ..clear()
          ..addAll(List.generate(shown.length, (_) => GlobalKey()));
      }
    });
  }

  bool _sameNames(List<MentionCandidate> a, List<MentionCandidate> b) {
    for (var i = 0; i < a.length; i++) {
      if (a[i].name != b[i].name ||
          a[i].subtitle != b[i].subtitle ||
          a[i].customName != b[i].customName) {
        return false;
      }
    }
    return true;
  }

  bool _acceptSelected() {
    final mention = _active;
    if (mention == null || _shown.isEmpty) return false;
    final index = _index.clamp(0, _shown.length - 1);
    final next = applyMention(
      widget.controller.value,
      mention,
      _shown[index].name,
    );
    final encoded = widget.encoder?.call(next.text) ?? next.text;
    if (utf8.encode(encoded).length > widget.maxBytes) return false;
    widget.controller.value = next;
    return true;
  }

  bool _onKey(KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return false;
    if (!widget.focusNode.hasFocus || _shown.isEmpty) return false;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowDown) {
      setState(() => _index = (_index + 1) % _shown.length);
      _reveal();
      return true;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      setState(() => _index = (_index - 1 + _shown.length) % _shown.length);
      _reveal();
      return true;
    }
    if (key == LogicalKeyboardKey.escape) {
      setState(() {
        _dismissedQuery = _active?.query;
        _dismissedStart = _active?.start;
        _shown = const [];
      });
      return true;
    }
    if ((key == LogicalKeyboardKey.enter ||
            key == LogicalKeyboardKey.numpadEnter) &&
        !HardwareKeyboard.instance.isShiftPressed) {
      _acceptSelected();
      return true;
    }
    return false;
  }

  void _reveal() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _index < 0 || _index >= _rowKeys.length) return;
      final context = _rowKeys[_index].currentContext;
      if (context == null) return;
      Scrollable.ensureVisible(context, alignment: 0.5);
    });
  }

  @override
  Widget build(BuildContext context) {
    final suggestions = _shown.isEmpty
        ? null
        : MentionSuggestionList(
            candidates: _shown,
            selectedIndex: _index,
            rowKeys: _rowKeys,
            scrollController: _scroll,
            onSelected: (index) {
              _index = index;
              _acceptSelected();
              widget.focusNode.requestFocus();
            },
          );
    return widget.builder(context, suggestions, _acceptSelected);
  }
}

/// The nickname list above the composer. Height is capped so the soft
/// keyboard still leaves the field on screen.
class MentionSuggestionList extends StatelessWidget {
  static const listKey = ValueKey('mention-suggestions');

  final List<MentionCandidate> candidates;
  final int selectedIndex;
  final List<GlobalKey> rowKeys;
  final ScrollController scrollController;
  final ValueChanged<int> onSelected;

  const MentionSuggestionList({
    super.key,
    required this.candidates,
    required this.selectedIndex,
    required this.rowKeys,
    required this.scrollController,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final maxHeight = (MediaQuery.sizeOf(context).height * 0.34).clamp(
      96.0,
      240.0,
    );
    // Same tap-region group as the text field, so a click on a row does not
    // count as tapping outside the field. Without this the field drops
    // focus on pointer down, the list unmounts, and the tap never lands.
    return TextFieldTapRegion(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 4, 10, 0),
        child: Semantics(
          namesRoute: false,
          label: context.l10n.mention_suggestions,
          child: Material(
            key: listKey,
            color: scheme.surfaceContainerHigh,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(MeshRadii.md),
              side: BorderSide(color: scheme.outlineVariant),
            ),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: maxHeight),
              child: ListView.builder(
                controller: scrollController,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: candidates.length,
                itemBuilder: (context, index) {
                  final candidate = candidates[index];
                  final selected = index == selectedIndex;
                  final subtitle = [
                    ?candidate.customName,
                    ?candidate.subtitle,
                  ].join(' · ');
                  return InkWell(
                    key: rowKeys[index],
                    canRequestFocus: false,
                    onTap: () => onSelected(index),
                    child: ColoredBox(
                      color: selected
                          ? scheme.primaryContainer
                          : scheme.surfaceContainerHigh,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          child: Row(
                            children: [
                              AvatarCircle(name: candidate.name, size: 32),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      candidate.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color: selected
                                                ? scheme.onPrimaryContainer
                                                : scheme.onSurface,
                                          ),
                                    ),
                                    if (subtitle.isNotEmpty)
                                      Text(
                                        subtitle,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: selected
                                                  ? scheme.onPrimaryContainer
                                                  : scheme.onSurfaceVariant,
                                            ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
