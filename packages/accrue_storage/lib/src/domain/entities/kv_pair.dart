/// Represents a namespaced key–value pair with minimal metadata.
class KvPair {
  const KvPair({
    required this.key,
    required this.value,
    this.namespace,
    this.contentType,
    this.secure = false,
    required this.createdAtUtc,
    required this.updatedAtUtc,
  }) : assert(key != '', 'key must be non-empty');

  /// Logical key (must be non-empty, trimmed).
  final String key;

  /// Optional namespace to group keys (e.g., "session", "user:123").
  final String? namespace;

  /// Stored value as UTF-8 text (JSON/stringified payloads allowed).
  final String value;

  /// Optional content type hint (e.g., "text/plain", "application/json").
  final String? contentType;

  /// Whether this entry should reside in secure storage.
  final bool secure;

  /// Creation timestamp (UTC).
  final DateTime createdAtUtc;

  /// Last update timestamp (UTC).
  final DateTime updatedAtUtc;

  /// Factory for new entries (timestamps default to now in UTC).
  factory KvPair.create({
    required String key,
    required String value,
    String? namespace,
    String? contentType,
    bool secure = false,
    DateTime? nowUtc,
  }) {
    final DateTime ts = nowUtc ?? DateTime.now().toUtc();
    return KvPair(
      key: key.trim(),
      value: value,
      namespace: _normalize(namespace),
      contentType: contentType,
      secure: secure,
      createdAtUtc: ts,
      updatedAtUtc: ts,
    );
  }

  KvPair copyWith({
    String? key,
    String? value,
    String? namespace,
    String? contentType,
    bool? secure,
    DateTime? createdAtUtc,
    DateTime? updatedAtUtc,
  }) {
    return KvPair(
      key: (key ?? this.key).trim(),
      value: value ?? this.value,
      namespace: namespace == null ? this.namespace : _normalize(namespace),
      contentType: contentType ?? this.contentType,
      secure: secure ?? this.secure,
      createdAtUtc: (createdAtUtc ?? this.createdAtUtc).toUtc(),
      updatedAtUtc: (updatedAtUtc ?? this.updatedAtUtc).toUtc(),
    );
  }

  Map<String, Object?> toMap() => {
    'key': key,
    'namespace': namespace,
    'value': value,
    'contentType': contentType,
    'secure': secure,
    'createdAtUtc': createdAtUtc.toIso8601String(),
    'updatedAtUtc': updatedAtUtc.toIso8601String(),
  };

  factory KvPair.fromMap(Map<String, Object?> map) {
    final Object? created = map['createdAtUtc'];
    final Object? updated = map['updatedAtUtc'];
    return KvPair(
      key: (map['key']! as String).trim(),
      value: map['value']! as String,
      namespace: _normalize(map['namespace'] as String?),
      contentType: map['contentType'] as String?,
      secure: (map['secure'] as bool?) ?? false,
      createdAtUtc: created is String
          ? DateTime.parse(created).toUtc()
          : (created! as DateTime).toUtc(),
      updatedAtUtc: updated is String
          ? DateTime.parse(updated).toUtc()
          : (updated! as DateTime).toUtc(),
    );
  }

  /// Computed key including namespace (e.g., "ns:key").
  String get fullKey =>
      namespace == null || namespace!.isEmpty ? key : '${namespace!}:$key';

  @override
  String toString() =>
      'KvPair(fullKey=$fullKey, secure=$secure, contentType=$contentType)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is KvPair &&
        key == other.key &&
        namespace == other.namespace &&
        value == other.value &&
        contentType == other.contentType &&
        secure == other.secure &&
        createdAtUtc.toUtc() == other.createdAtUtc.toUtc() &&
        updatedAtUtc.toUtc() == other.updatedAtUtc.toUtc();
  }

  @override
  int get hashCode => Object.hash(
    key,
    namespace,
    value,
    contentType,
    secure,
    createdAtUtc.toUtc(),
    updatedAtUtc.toUtc(),
  );
}

String? _normalize(String? s) {
  if (s == null) return null;
  final t = s.trim();
  return t.isEmpty ? null : t;
}
