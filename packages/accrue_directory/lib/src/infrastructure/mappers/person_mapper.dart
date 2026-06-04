import 'package:accrue_directory/src/domain/entities/person.dart';
import 'package:accrue_directory/src/infrastructure/mappers/person_document_type_mapper.dart';

class PersonMapper {
  const PersonMapper._();

  static Person fromJson(Map<String, dynamic> json) {
    return Person(
      code: json['code'] as String,
      id: json['id'] as int,
      idCard: json['idCard'] as String,
      idCardVerified: json['idCardVerified'] as bool,
      juridicalPerson: json['juridicalPerson'] as bool,
      birthdate: json['birthdate'] == null
          ? null
          : DateTime.parse(json['birthdate'].toString()),
      documentType: json['documentType'] == null
          ? null
          : PersonDocumentTypeMapper.fromJson(
              json['documentType'] as Map<String, dynamic>,
            ),
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      socialReason: json['socialReason'] as String?,
    );
  }
}
