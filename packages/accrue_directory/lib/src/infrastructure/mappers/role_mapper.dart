import 'package:accrue_directory/src/domain/entities/role.dart';

class RoleMapper {
  const RoleMapper._();

  static Role fromJson(Map<String, dynamic> json) {
    return Role(
      id: json['id'] as int,
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      active: json['active'] as bool,
      creationDate: json['creationDate'] == null
          ? null
          : DateTime.parse(json['creationDate'] as String),
      updateDate: json['updateDate'] == null
          ? null
          : DateTime.parse(json['updateDate'] as String),
      editable: json['editable'] as bool,
      permissions: (json['permissions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );
  }

  static Map<String, dynamic> toJson(Role role) {
    return {
      'id': role.id,
      'code': role.code,
      'name': role.name,
      'description': role.description,
      'active': role.active,
      'editable': role.editable,
      'permissions': role.permissions,
    };
  }
}
