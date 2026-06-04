import 'package:accrue_directory/src/domain/entities/company.dart';

class AccountingPeriod {
  const AccountingPeriod({
    required this.id,
    required this.code,
    this.company,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.creationDate,
    required this.updateDate,
    required this.createdBy,
    required this.updatedBy,
  });

  final int id;
  final String code;
  final Company? company;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime creationDate;
  final DateTime updateDate;
  final String createdBy;
  final String updatedBy;

  AccountingPeriod copyWith({
    int? id,
    String? code,
    Company? company,
    String? name,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? creationDate,
    DateTime? updateDate,
    String? createdBy,
    String? updatedBy,
  }) {
    return AccountingPeriod(
      id: id ?? this.id,
      code: code ?? this.code,
      company: company ?? this.company,
      name: name ?? this.name,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      creationDate: creationDate ?? this.creationDate,
      updateDate: updateDate ?? this.updateDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
    );
  }
}
