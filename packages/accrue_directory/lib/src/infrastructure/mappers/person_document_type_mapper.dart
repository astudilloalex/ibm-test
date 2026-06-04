import 'package:accrue_directory/src/domain/entities/person_document_type.dart';
import 'package:accrue_directory/src/infrastructure/mappers/country_mapper.dart';

class PersonDocumentTypeMapper {
  const PersonDocumentTypeMapper._();

  static PersonDocumentType fromJson(Map<String, dynamic> json) {
    return PersonDocumentType(
      active: json['active'] as bool,
      code: json['code'] as String,
      id: json['id'] as int,
      name: json['name'] as String,
      country: json['country'] == null
          ? null
          : CountryMapper.fromJson(json['country'] as Map<String, dynamic>),
      description: json['description'] as String?,
    );
  }
}
