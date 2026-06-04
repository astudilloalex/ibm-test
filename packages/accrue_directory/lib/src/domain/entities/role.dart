class Role {
  const Role({
    this.id = 0,
    this.code = '',
    required this.name,
    this.description,
    this.active = true,
    this.creationDate,
    this.updateDate,
    this.editable = true,
    this.permissions = const <String>[],
  });

  final int id;
  final String code;
  final String name;
  final String? description;
  final bool active;
  final DateTime? creationDate;
  final DateTime? updateDate;
  final bool editable;
  final List<String> permissions;

  Role copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    bool? active,
    DateTime? creationDate,
    DateTime? updateDate,
    bool? editable,
    List<String>? permissions,
  }) {
    return Role(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      active: active ?? this.active,
      creationDate: creationDate ?? this.creationDate,
      updateDate: updateDate ?? this.updateDate,
      editable: editable ?? this.editable,
      permissions: permissions ?? this.permissions,
    );
  }
}
