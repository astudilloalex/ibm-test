import 'package:accrue_directory/src/domain/entities/company.dart';
import 'package:accrue_directory/src/domain/entities/company_currency_id.dart';
import 'package:accrue_directory/src/domain/entities/currency.dart';

class CompanyCurrency {
  const CompanyCurrency({
    required this.id,
    required this.isBaseCurrency,
    required this.active,
    required this.creationDate,
    required this.updateDate,
    this.company,
    this.currency,
  });

  final CompanyCurrencyId id;
  final bool isBaseCurrency;
  final bool active;
  final DateTime creationDate;
  final DateTime updateDate;
  final Company? company;
  final Currency? currency;

  CompanyCurrency copyWith({
    CompanyCurrencyId? id,
    bool? isBaseCurrency,
    bool? active,
    DateTime? creationDate,
    DateTime? updateDate,
    Company? company,
    Currency? currency,
  }) {
    return CompanyCurrency(
      id: id ?? this.id,
      isBaseCurrency: isBaseCurrency ?? this.isBaseCurrency,
      active: active ?? this.active,
      creationDate: creationDate ?? this.creationDate,
      updateDate: updateDate ?? this.updateDate,
      company: company ?? this.company,
      currency: currency ?? this.currency,
    );
  }
}
