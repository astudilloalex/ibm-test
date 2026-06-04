import 'package:accrue_directory/src/domain/entities/accounting_period.dart';
import 'package:accrue_directory/src/domain/entities/system_module.dart';
import 'package:accrue_directory/src/domain/enums/period_status.dart';

class AccountingPeriodSystemModule {
  const AccountingPeriodSystemModule({
    required this.id,
    required this.code,
    this.period,
    this.module,
    required this.status,
    this.lockedAt,
    this.lockedBy,
    this.closedAt,
    this.closedBy,
    this.allowedBackpostUntil,
    this.allowedForwardpostUntil,
    this.notes,
    required this.active,
    required this.creationDate,
    required this.updateDate,
    required this.userCode,
  });

  final int id;
  final String code;
  final AccountingPeriod? period;
  final SystemModule? module;
  final PeriodStatus status;
  final DateTime? lockedAt;
  final String? lockedBy;
  final DateTime? closedAt;
  final String? closedBy;
  final DateTime? allowedBackpostUntil;
  final DateTime? allowedForwardpostUntil;
  final String? notes;
  final bool active;
  final DateTime creationDate;
  final DateTime updateDate;
  final String userCode;

  AccountingPeriodSystemModule copyWith({
    int? id,
    String? code,
    AccountingPeriod? period,
    SystemModule? module,
    PeriodStatus? status,
    DateTime? lockedAt,
    String? lockedBy,
    DateTime? closedAt,
    String? closedBy,
    DateTime? allowedBackpostUntil,
    DateTime? allowedForwardpostUntil,
    String? notes,
    bool? active,
    DateTime? creationDate,
    DateTime? updateDate,
    String? userCode,
  }) {
    return AccountingPeriodSystemModule(
      id: id ?? this.id,
      code: code ?? this.code,
      period: period ?? this.period,
      module: module ?? this.module,
      status: status ?? this.status,
      lockedAt: lockedAt ?? this.lockedAt,
      lockedBy: lockedBy ?? this.lockedBy,
      closedAt: closedAt ?? this.closedAt,
      closedBy: closedBy ?? this.closedBy,
      allowedBackpostUntil: allowedBackpostUntil ?? this.allowedBackpostUntil,
      allowedForwardpostUntil:
          allowedForwardpostUntil ?? this.allowedForwardpostUntil,
      notes: notes ?? this.notes,
      active: active ?? this.active,
      creationDate: creationDate ?? this.creationDate,
      updateDate: updateDate ?? this.updateDate,
      userCode: userCode ?? this.userCode,
    );
  }
}
