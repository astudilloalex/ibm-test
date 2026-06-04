class SystemModule {
  const SystemModule({
    required this.id,
    required this.code,
    required this.name,
    required this.isSystem,
    required this.active,
  });

  final int id;
  final String code;
  final String name;
  final bool isSystem;
  final bool active;

  SystemModule copyWith({
    int? id,
    String? code,
    String? name,
    bool? isSystem,
    bool? active,
  }) {
    return SystemModule(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      isSystem: isSystem ?? this.isSystem,
      active: active ?? this.active,
    );
  }
}
