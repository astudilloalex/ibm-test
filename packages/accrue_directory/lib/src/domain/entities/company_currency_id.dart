class CompanyCurrencyId {
  const CompanyCurrencyId({required this.companyId, required this.currencyId});

  final int companyId;
  final int currencyId;

  CompanyCurrencyId copyWith({int? companyId, int? currencyId}) {
    return CompanyCurrencyId(
      companyId: companyId ?? this.companyId,
      currencyId: currencyId ?? this.currencyId,
    );
  }
}
