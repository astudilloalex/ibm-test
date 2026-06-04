import 'package:accrue_directory/src/domain/entities/accounting_period_system_module.dart';
import 'package:accrue_directory/src/domain/enums/period_module_action.dart';
import 'package:accrue_directory/src/domain/enums/period_status.dart';

class AccountingPeriodSystemModuleAudit {
  const AccountingPeriodSystemModuleAudit({
    required this.id,
    this.periodModule,
    required this.companyCode,
    required this.periodCode,
    required this.moduleCode,
    required this.action,
    this.oldStatus,
    this.newStatus,
    this.reason,
    this.notes,
    required this.userCode,
    required this.creationDate,
  });

  final int id;
  final AccountingPeriodSystemModule? periodModule;
  final String companyCode;
  final String periodCode;
  final String moduleCode;
  final PeriodModuleAction action;
  final PeriodStatus? oldStatus;
  final PeriodStatus? newStatus;
  final String? reason;
  final String? notes;
  final String userCode;
  final DateTime creationDate;

  AccountingPeriodSystemModuleAudit copyWith({
    int? id,
    AccountingPeriodSystemModule? periodModule,
    String? companyCode,
    String? periodCode,
    String? moduleCode,
    PeriodModuleAction? action,
    PeriodStatus? oldStatus,
    PeriodStatus? newStatus,
    String? reason,
    String? notes,
    String? userCode,
    DateTime? creationDate,
  }) {
    return AccountingPeriodSystemModuleAudit(
      id: id ?? this.id,
      periodModule: periodModule ?? this.periodModule,
      companyCode: companyCode ?? this.companyCode,
      periodCode: periodCode ?? this.periodCode,
      moduleCode: moduleCode ?? this.moduleCode,
      action: action ?? this.action,
      oldStatus: oldStatus ?? this.oldStatus,
      newStatus: newStatus ?? this.newStatus,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
      userCode: userCode ?? this.userCode,
      creationDate: creationDate ?? this.creationDate,
    );
  }
}
