import 'package:accrue_directory/src/domain/entities/permission.dart';

class PermissionMapper {
  const PermissionMapper._();

  static Permission fromJson(Map<String, dynamic> json) {
    return Permission(
      id: json['id'] as int,
      code: json['code'] as String,
      action: json['action'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      active: json['active'] as bool,
    );
  }
}
