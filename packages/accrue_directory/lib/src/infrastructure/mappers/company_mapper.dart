import 'package:accrue_directory/src/domain/entities/company.dart';
import 'package:accrue_directory/src/infrastructure/mappers/organization_mapper.dart';
import 'package:accrue_directory/src/infrastructure/mappers/person_mapper.dart';
import 'package:accrue_directory/src/infrastructure/mappers/user_mapper.dart';

class CompanyMapper {
  const CompanyMapper._();

  static Company fromJson(Map<String, dynamic> json) {
    return Company(
      id: json['id'] as int,
      code: json['code'] as String,
      tradename: json['tradename'] as String,
      description: json['description'] as String?,
      active: json['active'] as bool,
      creationDate: DateTime.parse(json['creationDate'] as String),
      updateDate: DateTime.parse(json['updateDate'] as String),
      organization: json['organization'] == null
          ? null
          : OrganizationMapper.fromJson(
              json['organization'] as Map<String, dynamic>,
            ),
      user: json['user'] == null
          ? null
          : UserMapper.fromJson(json['user'] as Map<String, dynamic>),
      createdByUser: json['createdByUser'] == null
          ? null
          : UserMapper.fromJson(json['createdByUser'] as Map<String, dynamic>),
      person: json['person'] == null
          ? null
          : PersonMapper.fromJson(json['person'] as Map<String, dynamic>),
    );
  }

  static Map<String, dynamic> jsonToCreate(Company company) {
    return {
      'idCard': company.person?.idCard,
      "documentTypeId": company.person?.documentType?.id,
      "juridicalPerson": company.person?.juridicalPerson,
      "tradename": company.tradename,
      "socialReason": company.person?.socialReason,
      "birthdate": company.person?.birthdate?.toUtc().toIso8601String(),
    };
  }
}
