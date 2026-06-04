import 'package:accrue_directory/src/domain/entities/company.dart';
import 'package:accrue_directory/src/domain/enums/account_type.dart';

class ChartOfAccount {
  const ChartOfAccount({
    required this.id,
    this.company,
    required this.code,
    required this.customCode,
    required this.name,
    required this.accountType,
    this.parentAccount,
    required this.level,
    required this.active,
    required this.creationDate,
    required this.updateDate,
    this.hasChildren = false,
  });

  final int id;
  final Company? company;
  final String code;
  final String customCode;
  final String name;
  final AccountType accountType;
  final ChartOfAccount? parentAccount;
  final int level;
  final bool active;
  final DateTime creationDate;
  final DateTime updateDate;
  final bool hasChildren;

  ChartOfAccount copyWith({
    int? id,
    Company? company,
    String? code,
    String? customCode,
    String? name,
    AccountType? accountType,
    ChartOfAccount? parentAccount,
    int? level,
    bool? active,
    DateTime? creationDate,
    DateTime? updateDate,
    bool? hasChildren,
  }) {
    return ChartOfAccount(
      id: id ?? this.id,
      company: company ?? this.company,
      code: code ?? this.code,
      customCode: customCode ?? this.customCode,
      name: name ?? this.name,
      accountType: accountType ?? this.accountType,
      parentAccount: parentAccount ?? this.parentAccount,
      level: level ?? this.level,
      active: active ?? this.active,
      creationDate: creationDate ?? this.creationDate,
      updateDate: updateDate ?? this.updateDate,
      hasChildren: hasChildren ?? this.hasChildren,
    );
  }
}
