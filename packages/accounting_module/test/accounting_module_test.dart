import 'package:accounting_module/accounting_module.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('exports chart of accounts route name', () {
    expect(
      AccountingRouteName.chartOfAccounts,
      equals('accounting.chartOfAccounts'),
    );
  });
}
