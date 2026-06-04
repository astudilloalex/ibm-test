import 'package:accrue_directory/src/domain/entities/person_document_type.dart';

class Person {
  const Person({
    required this.id,
    required this.code,
    required this.idCard,
    this.firstName,
    this.lastName,
    this.socialReason,
    this.birthdate,
    required this.juridicalPerson,
    required this.idCardVerified,
    this.documentType,
  });

  final int id;
  final String code;
  final String idCard;
  final String? firstName;
  final String? lastName;
  final String? socialReason;
  final DateTime? birthdate;
  final bool juridicalPerson;
  final bool idCardVerified;
  final PersonDocumentType? documentType;

  Person copyWith({
    int? id,
    String? code,
    String? idCard,
    String? firstName,
    String? lastName,
    String? socialReason,
    DateTime? birthdate,
    bool? juridicalPerson,
    bool? idCardVerified,
    PersonDocumentType? documentType,
  }) {
    return Person(
      id: id ?? this.id,
      code: code ?? this.code,
      idCard: idCard ?? this.idCard,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      socialReason: socialReason ?? this.socialReason,
      birthdate: birthdate ?? this.birthdate,
      juridicalPerson: juridicalPerson ?? this.juridicalPerson,
      idCardVerified: idCardVerified ?? this.idCardVerified,
      documentType: documentType ?? this.documentType,
    );
  }
}
