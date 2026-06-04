import 'package:accrue_directory/src/domain/entities/chart_of_account.dart';
import 'package:accrue_directory/src/domain/enums/account_type.dart';

class ChartOfAccountMapper {
  const ChartOfAccountMapper._();

  static ChartOfAccount fromJson(Map<String, dynamic> json) {
    return ChartOfAccount(
      id: json['id'] as int,
      code: json['code'] as String,
      customCode: json['customCode'] as String,
      name: json['name'] as String,
      accountType: AccountType.values.firstWhere(
        (type) => type.name == json['accountType'] as String,
      ),
      parentAccount: json['parentAccount'] != null
          ? ChartOfAccountMapper.fromJson(
              json['parentAccount'] as Map<String, dynamic>,
            )
          : null,
      level: json['level'] as int,
      active: json['active'] as bool,
      creationDate: DateTime.parse(json['creationDate'] as String),
      updateDate: DateTime.parse(json['updateDate'] as String),
      hasChildren: json['hasChildren'] as bool,
    );
  }
}
