import 'package:accrue_directory/src/domain/entities/organization.dart';

class OrganizationMapper {
  const OrganizationMapper._();

  static Organization fromJson(Map<String, dynamic> json) {
    return Organization(
      id: json['id'] as int,
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      active: json['active'] as bool,
      creationDate: DateTime.parse(json['creationDate'] as String),
      updateDate: DateTime.parse(json['updateDate'] as String),
    );
  }

  static Map<String, dynamic> toJson(Organization organization) {
    return {
      'id': organization.id,
      'code': organization.code,
      'name': organization.name,
      if (organization.description != null)
        'description': organization.description,
      'active': organization.active,
      'creationDate': organization.creationDate.toIso8601String(),
      'updateDate': organization.updateDate.toIso8601String(),
    };
  }
}
