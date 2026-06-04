class Permission {
  const Permission({
    required this.id,
    required this.code,
    required this.action,
    required this.name,
    required this.description,
    this.active = true,
  });

  final int id;
  final String code;
  final String action;
  final String name;
  final String description;
  final bool active;

  Permission copyWith({
    int? id,
    String? code,
    String? action,
    String? name,
    String? description,
    bool? active,
  }) {
    return Permission(
      id: id ?? this.id,
      code: code ?? this.code,
      action: action ?? this.action,
      name: name ?? this.name,
      description: description ?? this.description,
      active: active ?? this.active,
    );
  }
}
