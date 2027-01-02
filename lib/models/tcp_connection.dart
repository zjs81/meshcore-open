/// A TCP radio the user connected to, listed on the TCP tab.
class TcpConnection {
  final String host;
  final int port;

  /// Name the user gave it, or empty.
  final String name;

  const TcpConnection({required this.host, required this.port, this.name = ''});

  static bool isValidPort(int? port) =>
      port != null && port >= 1 && port <= 65535;

  /// Host and port as one text, with brackets around an IPv6 address.
  String get endpoint => host.contains(':') ? '[$host]:$port' : '$host:$port';

  /// Whether both point to the same radio, whatever their names.
  bool sameEndpoint(TcpConnection other) =>
      port == other.port && host.toLowerCase() == other.host.toLowerCase();

  Map<String, dynamic> toJson() => {
    'host': host,
    'port': port,
    if (name.isNotEmpty) 'name': name,
  };

  /// Null when [json] has no usable endpoint, such as in an edited backup.
  static TcpConnection? fromJson(Object? json) {
    if (json is! Map) return null;
    final host = json['host'];
    final port = json['port'];
    final name = json['name'];
    if (host is! String || host.trim().isEmpty) return null;
    if (port is! int || !isValidPort(port)) return null;
    return TcpConnection(
      host: host.trim(),
      port: port,
      name: name is String ? name.trim() : '',
    );
  }

  static List<TcpConnection> listFromJson(Object? json) => [
    if (json is List)
      for (final entry in json) ?fromJson(entry),
  ];

  @override
  bool operator ==(Object other) =>
      other is TcpConnection &&
      other.host == host &&
      other.port == port &&
      other.name == name;

  @override
  int get hashCode => Object.hash(host, port, name);
}
