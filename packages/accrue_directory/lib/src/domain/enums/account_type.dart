enum AccountType implements Comparable<AccountType> {
  asset('ASSET'),
  liability('LIABILITY'),
  equity('EQUITY'),
  income('INCOME'),
  expense('EXPENSE'),
  otherComprehensiveIncome('OTHER_COMPREHENSIVE_INCOME');

  const AccountType(this.name);
  final String name;

  @override
  int compareTo(AccountType other) {
    return name.compareTo(other.name);
  }
}
