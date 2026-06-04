import 'package:accrue_directory/src/domain/entities/country.dart';

class PersonDocumentType {
  PersonDocumentType({
    required this.id,
    required this.code,
    required this.name,
    this.description,
    required this.active,
    this.country,
  });

  final int id;
  final String code;
  final String name;
  final String? description;
  final bool active;
  final Country? country;

  PersonDocumentType copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    bool? active,
    DateTime? creationDate,
    DateTime? updateDate,
    Country? country,
  }) {
    return PersonDocumentType(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      active: active ?? this.active,
      country: country ?? this.country,
    );
  }
}
