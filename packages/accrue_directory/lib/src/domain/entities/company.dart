import 'package:accrue_directory/src/domain/entities/organization.dart';
import 'package:accrue_directory/src/domain/entities/person.dart';
import 'package:accrue_directory/src/domain/entities/user.dart';

class Company {
  const Company({
    required this.id,
    required this.code,
    required this.tradename,
    this.description,
    required this.active,
    required this.creationDate,
    required this.updateDate,
    this.organization,
    this.user,
    this.createdByUser,
    this.person,
  });

  final int id;
  final String code;
  final String tradename;
  final String? description;
  final bool active;
  final DateTime creationDate;
  final DateTime updateDate;
  final Organization? organization;
  final User? user;
  final User? createdByUser;
  final Person? person;

  Company copyWith({
    int? id,
    String? code,
    String? tradename,
    String? description,
    bool? active,
    DateTime? creationDate,
    DateTime? updateDate,
    Organization? organization,
    User? user,
    User? createdByUser,
    Person? person,
  }) {
    return Company(
      id: id ?? this.id,
      code: code ?? this.code,
      tradename: tradename ?? this.tradename,
      description: description ?? this.description,
      active: active ?? this.active,
      creationDate: creationDate ?? this.creationDate,
      updateDate: updateDate ?? this.updateDate,
      organization: organization ?? this.organization,
      user: user ?? this.user,
      createdByUser: createdByUser ?? this.createdByUser,
      person: person ?? this.person,
    );
  }
}
