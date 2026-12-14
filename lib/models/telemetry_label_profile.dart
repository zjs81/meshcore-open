import 'dart:convert';

/// Value keys [CayenneLpp.parseByChannel] produces, the lppType vocabulary of
/// a label profile (docs/telemetry_profiles/telemetry-label-profile.schema.json).
const Set<String> telemetryLppTypes = {
  'digitalInput',
  'digitalOutput',
  'analogInput',
  'analogOutput',
  'generic',
  'luminosity',
  'presence',
  'temperature',
  'humidity',
  'accelerometer',
  'pressure',
  'altitude',
  'voltage',
  'current',
  'frequency',
  'percentage',
  'concentration',
  'power',
  'distance',
  'energy',
  'direction',
  'time',
  'gyrometer',
  'colour',
  'gps',
  'switch',
  'polyline',
};

/// Newest schemaVersion this app reads. Version 1 files load unchanged.
const int telemetryProfileSchemaVersion = 2;

enum TelemetryValueFormat { number, duration, boolean }

/// Seconds as at most the two largest adjacent units: 3900 -> "1 h 5 m",
/// 45 -> "45 s", 90061 -> "1 d 1 h", 3605 -> "1 h". Keeps a minus sign.
String formatTelemetryDuration(num seconds) {
  final total = seconds.round();
  final sign = total < 0 ? '-' : '';
  var rest = total.abs();
  const units = [(86400, 'd'), (3600, 'h'), (60, 'm'), (1, 's')];
  final parts = <String>[];
  for (final (size, name) in units) {
    final count = rest ~/ size;
    rest -= count * size;
    if (count > 0) {
      parts.add('$count $name');
    } else if (parts.isNotEmpty) {
      break;
    }
    if (parts.length == 2) break;
  }
  if (parts.isEmpty) return '0 s';
  return '$sign${parts.join(' ')}';
}

FormatException _bad(String message) =>
    FormatException('Telemetry label profile: $message');

String? _optString(Map<String, dynamic> json, String key, {int? maxLength}) {
  final value = json[key];
  if (value == null) return null;
  if (value is! String) throw _bad('"$key" must be text');
  if (maxLength != null && value.length > maxLength) {
    throw _bad('"$key" is longer than $maxLength characters');
  }
  return value;
}

int _int(dynamic value, String what, {int min = 0, int max = 255}) {
  if (value is! num || value != value.roundToDouble()) {
    throw _bad('$what must be a whole number');
  }
  final i = value.toInt();
  if (i < min || i > max) throw _bad('$what must be $min-$max');
  return i;
}

String _lppType(dynamic value, String where) {
  if (value is! String || !telemetryLppTypes.contains(value)) {
    throw _bad('$where has unknown lppType "$value"');
  }
  return value;
}

/// How one LPP value is shown: name, unit, value words, scaling, format.
class TelemetryFieldLabel {
  const TelemetryFieldLabel({
    required this.lppType,
    this.name,
    this.unit,
    this.valueWords = const {},
    this.scaleMultiply,
    this.scaleOffset,
    this.decimals,
    this.format,
    this.hide = false,
    this.note,
  });

  final String lppType;
  final String? name;
  final String? unit;
  final Map<int, String> valueWords;
  final double? scaleMultiply;
  final double? scaleOffset;
  final int? decimals;
  final TelemetryValueFormat? format;
  final bool hide;
  final String? note;

  bool get _hasScale =>
      scaleMultiply != null || scaleOffset != null || decimals != null;

  /// False when the label only renames the field, so the app keeps its own
  /// value text (battery %, °C/°F and so on).
  bool get changesValue =>
      unit != null || valueWords.isNotEmpty || _hasScale || format != null;

  /// The profile's text for [value], or null to keep the app's own text.
  String? formatValue(dynamic value) {
    if (!changesValue || value is! num) return null;
    if (value == value.roundToDouble()) {
      final word = valueWords[value.toInt()];
      if (word != null) return word;
    }
    final scaled = value * (scaleMultiply ?? 1) + (scaleOffset ?? 0);
    final String text;
    switch (format) {
      case TelemetryValueFormat.duration:
        text = formatTelemetryDuration(scaled);
      case TelemetryValueFormat.boolean:
        text = scaled == 0 ? 'No' : 'Yes';
      case TelemetryValueFormat.number:
      case null:
        if (decimals != null) {
          text = scaled.toStringAsFixed(decimals!);
        } else if (scaled == scaled.roundToDouble()) {
          text = scaled.toInt().toString();
        } else {
          text = scaled.toStringAsFixed(2);
        }
    }
    final suffix = unit;
    if (suffix == null || suffix.isEmpty) return text;
    return '$text $suffix';
  }

  factory TelemetryFieldLabel.fromJson(Map<String, dynamic> json, String at) {
    const known = {
      'channel',
      'group',
      'lppType',
      'name',
      'unit',
      'valueWords',
      'scale',
      'format',
      'hide',
      'note',
    };
    for (final key in json.keys) {
      if (!known.contains(key)) throw _bad('$at has unknown field "$key"');
    }
    final words = <int, String>{};
    final rawWords = json['valueWords'];
    if (rawWords != null) {
      if (rawWords is! Map) throw _bad('$at valueWords must be an object');
      for (final MapEntry(:key, :value) in rawWords.entries) {
        final k = int.tryParse('$key');
        if (k == null || !RegExp(r'^-?[0-9]+$').hasMatch('$key')) {
          throw _bad('$at valueWords key "$key" is not a whole number');
        }
        if (value is! String || value.isEmpty || value.length > 40) {
          throw _bad('$at valueWords "$key" must be 1-40 characters');
        }
        words[k] = value;
      }
    }
    double? multiply;
    double? offset;
    int? decimals;
    final scale = json['scale'];
    if (scale != null) {
      if (scale is! Map) throw _bad('$at scale must be an object');
      for (final key in scale.keys) {
        if (!const {'multiply', 'offset', 'decimals'}.contains(key)) {
          throw _bad('$at scale has unknown field "$key"');
        }
      }
      final m = scale['multiply'];
      final o = scale['offset'];
      if (m != null && m is! num) throw _bad('$at scale.multiply not a number');
      if (o != null && o is! num) throw _bad('$at scale.offset not a number');
      multiply = (m as num?)?.toDouble();
      offset = (o as num?)?.toDouble();
      if (scale['decimals'] != null) {
        decimals = _int(scale['decimals'], '$at scale.decimals', max: 6);
      }
    }
    final rawFormat = json['format'];
    TelemetryValueFormat? format;
    if (rawFormat != null) {
      format = TelemetryValueFormat.values.firstWhere(
        (f) => f.name == rawFormat,
        orElse: () => throw _bad('$at has unknown format "$rawFormat"'),
      );
    }
    final hide = json['hide'];
    if (hide != null && hide is! bool) {
      throw _bad('$at hide must be true/false');
    }
    final name = _optString(json, 'name', maxLength: 40);
    if (name != null && name.isEmpty) throw _bad('$at name is empty');
    return TelemetryFieldLabel(
      lppType: _lppType(json['lppType'], at),
      name: name,
      unit: _optString(json, 'unit', maxLength: 16),
      valueWords: words,
      scaleMultiply: multiply,
      scaleOffset: offset,
      decimals: decimals,
      format: format,
      hide: hide == true,
      note: _optString(json, 'note', maxLength: 300),
    );
  }

  Map<String, dynamic> toJson() => {
    'lppType': lppType,
    if (name != null) 'name': name,
    if (unit != null) 'unit': unit,
    if (valueWords.isNotEmpty)
      'valueWords': {for (final e in valueWords.entries) '${e.key}': e.value},
    if (_hasScale)
      'scale': {
        if (scaleMultiply != null) 'multiply': scaleMultiply,
        if (scaleOffset != null) 'offset': scaleOffset,
        if (decimals != null) 'decimals': decimals,
      },
    if (format != null) 'format': format!.name,
    if (hide) 'hide': true,
    if (note != null) 'note': note,
  };
}

/// A label for one fixed channel + lppType.
class TelemetryChannelLabel {
  const TelemetryChannelLabel({
    required this.channel,
    required this.field,
    this.group,
  });

  final int channel;
  final String? group;
  final TelemetryFieldLabel field;

  Map<String, dynamic> toJson() => {
    'channel': channel,
    'lppType': field.lppType,
    if (group != null) 'group': group,
    ...field.toJson()..remove('lppType'),
  };
}

/// Labels a sensor whose channel floats: claims every channel in
/// [minChannel]..[maxChannel] whose values include all [requireTypes].
class TelemetrySensorRule {
  const TelemetrySensorRule({
    required this.minChannel,
    required this.maxChannel,
    required this.requireTypes,
    required this.labels,
    this.id,
    this.group,
  });

  final String? id;
  final int minChannel;
  final int maxChannel;
  final List<String> requireTypes;
  final String? group;
  final Map<String, TelemetryFieldLabel> labels;

  bool matches(int channel, Iterable<String> valueKeys) {
    if (channel < minChannel || channel > maxChannel) return false;
    final keys = valueKeys.toSet();
    return requireTypes.every(keys.contains);
  }

  String? groupFor(int channel) => group?.replaceAll('{channel}', '$channel');

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'channelRange': {'min': minChannel, 'max': maxChannel},
    'requireTypes': requireTypes,
    if (group != null) 'group': group,
    'labels': [for (final l in labels.values) l.toJson()],
  };
}

/// What a profile says about one field: its card [group] (null keeps
/// "Channel N") and its [field] label (null keeps the stock label).
class ResolvedTelemetryLabel {
  const ResolvedTelemetryLabel({this.group, this.field});
  final String? group;
  final TelemetryFieldLabel? field;
}

/// Display labels for a node's Cayenne LPP telemetry. Display only: it never
/// changes what is parsed.
class TelemetryLabelProfile {
  TelemetryLabelProfile({
    required this.schemaVersion,
    required this.id,
    required this.name,
    this.description,
    this.author,
    this.profileVersion,
    this.firmwareVersionRegex,
    this.channels = const [],
    this.sensorRules = const [],
  }) : _firmwareRegex = firmwareVersionRegex == null
           ? null
           : RegExp(firmwareVersionRegex);

  final int schemaVersion;
  final String id;
  final String name;
  final String? description;
  final String? author;
  final String? profileVersion;
  final String? firmwareVersionRegex;
  final List<TelemetryChannelLabel> channels;
  final List<TelemetrySensorRule> sensorRules;
  final RegExp? _firmwareRegex;

  /// True when this profile auto-applies to a node whose 'ver' reply is
  /// [firmwareVersion].
  bool matchesFirmware(String? firmwareVersion) {
    final regex = _firmwareRegex;
    if (regex == null || firmwareVersion == null) return false;
    return regex.hasMatch(firmwareVersion.trim());
  }

  /// The label for value [key] on [channel], whose parsed values are
  /// [channelValues]. Explicit channel entries win over sensor rules.
  ResolvedTelemetryLabel? labelFor(
    int channel,
    String key,
    Map<String, dynamic> channelValues,
  ) {
    for (final entry in channels) {
      if (entry.channel == channel && entry.field.lppType == key) {
        return ResolvedTelemetryLabel(group: entry.group, field: entry.field);
      }
    }
    final rule = ruleFor(channel, channelValues.keys);
    if (rule == null) return null;
    return ResolvedTelemetryLabel(
      group: rule.groupFor(channel),
      field: rule.labels[key],
    );
  }

  /// The first sensor rule that claims [channel], if any.
  TelemetrySensorRule? ruleFor(int channel, Iterable<String> valueKeys) {
    for (final rule in sensorRules) {
      if (rule.matches(channel, valueKeys)) return rule;
    }
    return null;
  }

  static TelemetryLabelProfile parse(String source) {
    final dynamic json;
    try {
      json = jsonDecode(source);
    } on FormatException catch (e) {
      throw _bad('not valid JSON (${e.message})');
    }
    if (json is! Map<String, dynamic>) {
      throw _bad('top level must be an object');
    }
    return TelemetryLabelProfile.fromJson(json);
  }

  /// Checks [json] against the schema rules the app depends on and throws
  /// [FormatException] with a readable reason when it doesn't fit.
  factory TelemetryLabelProfile.fromJson(Map<String, dynamic> json) {
    const known = {
      r'$schema',
      'schemaVersion',
      'id',
      'name',
      'description',
      'author',
      'profileVersion',
      'match',
      'channels',
      'sensorRules',
    };
    for (final key in json.keys) {
      if (!known.contains(key)) throw _bad('unknown field "$key"');
    }
    final version = json['schemaVersion'];
    if (version != 1 && version != 2) {
      throw _bad(
        'schemaVersion $version is not supported '
        '(this app reads 1-$telemetryProfileSchemaVersion)',
      );
    }
    final id = json['id'];
    if (id is! String || !RegExp(r'^[a-z0-9][a-z0-9._-]{1,63}$').hasMatch(id)) {
      throw _bad('"id" must be 2-64 of a-z 0-9 . _ -');
    }
    final name = json['name'];
    if (name is! String || name.isEmpty || name.length > 64) {
      throw _bad('"name" must be 1-64 characters');
    }
    String? regex;
    final match = json['match'];
    if (match != null) {
      if (match is! Map) throw _bad('"match" must be an object');
      for (final key in match.keys) {
        if (key != 'firmwareVersionRegex') {
          throw _bad('match has unknown field "$key"');
        }
      }
      final source = match['firmwareVersionRegex'];
      if (source is! String || source.isEmpty || source.length > 256) {
        throw _bad('match.firmwareVersionRegex must be 1-256 characters');
      }
      try {
        RegExp(source);
      } on FormatException catch (e) {
        throw _bad('match.firmwareVersionRegex is not valid: ${e.message}');
      }
      regex = source;
    }

    final channels = <TelemetryChannelLabel>[];
    final rawChannels = json['channels'] ?? const [];
    if (rawChannels is! List) throw _bad('"channels" must be a list');
    if (rawChannels.length > 64) throw _bad('more than 64 channels');
    final seen = <String>{};
    for (final (i, raw) in rawChannels.indexed) {
      final at = 'channels[$i]';
      if (raw is! Map<String, dynamic>) throw _bad('$at must be an object');
      final channel = _int(raw['channel'], '$at.channel');
      final field = TelemetryFieldLabel.fromJson(raw, at);
      if (!seen.add('$channel/${field.lppType}')) {
        throw _bad('$at repeats channel $channel ${field.lppType}');
      }
      final group = _optString(raw, 'group', maxLength: 40);
      channels.add(
        TelemetryChannelLabel(channel: channel, field: field, group: group),
      );
    }

    final rules = <TelemetrySensorRule>[];
    final rawRules = json['sensorRules'];
    if (rawRules != null) {
      if (version == 1) {
        throw _bad('sensorRules needs schemaVersion 2');
      }
      if (rawRules is! List || rawRules.isEmpty || rawRules.length > 16) {
        throw _bad('"sensorRules" must be a list of 1-16 rules');
      }
      for (final (i, raw) in rawRules.indexed) {
        rules.add(_parseRule(raw, 'sensorRules[$i]'));
      }
    }
    if (version == 1 && channels.isEmpty) {
      throw _bad('a schemaVersion 1 profile needs at least one channel');
    }
    if (channels.isEmpty && rules.isEmpty) {
      throw _bad('profile has no channels and no sensorRules');
    }

    return TelemetryLabelProfile(
      schemaVersion: version as int,
      id: id,
      name: name,
      description: _optString(json, 'description', maxLength: 500),
      author: _optString(json, 'author', maxLength: 64),
      profileVersion: _optString(json, 'profileVersion', maxLength: 32),
      firmwareVersionRegex: regex,
      channels: List.unmodifiable(channels),
      sensorRules: List.unmodifiable(rules),
    );
  }

  static TelemetrySensorRule _parseRule(dynamic raw, String at) {
    if (raw is! Map<String, dynamic>) throw _bad('$at must be an object');
    for (final key in raw.keys) {
      if (!const {
        'id',
        'channelRange',
        'requireTypes',
        'group',
        'labels',
      }.contains(key)) {
        throw _bad('$at has unknown field "$key"');
      }
    }
    final range = raw['channelRange'];
    if (range is! Map) throw _bad('$at.channelRange must be an object');
    final min = _int(range['min'], '$at.channelRange.min');
    final max = _int(range['max'], '$at.channelRange.max');
    if (min > max) throw _bad('$at.channelRange min $min is above max $max');
    final rawTypes = raw['requireTypes'];
    if (rawTypes is! List || rawTypes.isEmpty || rawTypes.length > 8) {
      throw _bad('$at.requireTypes must list 1-8 lppTypes');
    }
    final types = [for (final t in rawTypes) _lppType(t, '$at.requireTypes')];
    if (types.toSet().length != types.length) {
      throw _bad('$at.requireTypes repeats a type');
    }
    final rawLabels = raw['labels'];
    if (rawLabels is! List || rawLabels.isEmpty || rawLabels.length > 16) {
      throw _bad('$at.labels must list 1-16 labels');
    }
    final labels = <String, TelemetryFieldLabel>{};
    for (final (i, l) in rawLabels.indexed) {
      final lat = '$at.labels[$i]';
      if (l is! Map<String, dynamic>) throw _bad('$lat must be an object');
      if (l.containsKey('channel') || l.containsKey('group')) {
        throw _bad('$lat cannot set channel or group');
      }
      final field = TelemetryFieldLabel.fromJson(l, lat);
      if (labels.containsKey(field.lppType)) {
        throw _bad('$lat repeats ${field.lppType}');
      }
      labels[field.lppType] = field;
    }
    return TelemetrySensorRule(
      id: _optString(raw, 'id', maxLength: 32),
      minChannel: min,
      maxChannel: max,
      requireTypes: List.unmodifiable(types),
      group: _optString(raw, 'group', maxLength: 40),
      labels: Map.unmodifiable(labels),
    );
  }

  Map<String, dynamic> toJson() => {
    'schemaVersion': schemaVersion,
    'id': id,
    'name': name,
    if (description != null) 'description': description,
    if (author != null) 'author': author,
    if (profileVersion != null) 'profileVersion': profileVersion,
    if (firmwareVersionRegex != null)
      'match': {'firmwareVersionRegex': firmwareVersionRegex},
    'channels': [for (final c in channels) c.toJson()],
    if (sensorRules.isNotEmpty)
      'sensorRules': [for (final r in sensorRules) r.toJson()],
  };

  String toPrettyJson() => const JsonEncoder.withIndent('  ').convert(toJson());
}

/// One telemetry value, ready to show.
class TelemetryDisplayItem {
  const TelemetryDisplayItem({
    required this.channel,
    required this.key,
    required this.value,
    required this.channelValues,
    this.label,
  });

  final int channel;
  final String key;
  final dynamic value;
  final Map<String, dynamic> channelValues;
  final TelemetryFieldLabel? label;
}

/// One telemetry card: a header and its rows.
class TelemetryDisplayGroup {
  TelemetryDisplayGroup(this.title);
  final String title;
  final List<TelemetryDisplayItem> items = [];
}

/// Lays parsed telemetry ([CayenneLpp.parseByChannel] output) out as cards.
/// Without a [profile] it is one card per channel titled [channelTitle], the
/// stock layout. With one, fields with the same group share a card (in order
/// of first appearance) and hidden fields are dropped.
List<TelemetryDisplayGroup> groupTelemetryForDisplay(
  List<Map<String, dynamic>> parsed,
  TelemetryLabelProfile? profile,
  String Function(int channel) channelTitle,
) {
  final groups = <String, TelemetryDisplayGroup>{};
  for (final entry in parsed) {
    final channel = entry['channel'];
    final values = entry['values'];
    if (channel is! int || values is! Map<String, dynamic>) continue;
    for (final MapEntry(:key, :value) in values.entries) {
      final resolved = profile?.labelFor(channel, key, values);
      if (resolved?.field?.hide ?? false) continue;
      // Profile groups and plain channels use separate keys, so a group
      // named "Channel 2" never merges with channel 2's own card.
      final group = resolved?.group;
      final groupKey = group != null ? 'g:$group' : 'c:$channel';
      groups
          .putIfAbsent(
            groupKey,
            () => TelemetryDisplayGroup(group ?? channelTitle(channel)),
          )
          .items
          .add(
            TelemetryDisplayItem(
              channel: channel,
              key: key,
              value: value,
              channelValues: values,
              label: resolved?.field,
            ),
          );
    }
  }
  return groups.values.toList();
}
