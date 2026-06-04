import 'package:subscription_module/src/domain/entities/subscription_plan.dart';

class SubscriptionPlanMapper {
  const SubscriptionPlanMapper._();

  static SubscriptionPlan fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      code: json['code'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      monthlyPrice: double.parse(json['monthlyPrice'].toString()),
      yearlyPrice: double.parse(json['yearlyPrice'].toString()),
      maxCompanies: json['maxCompanies'] as int,
      maxUsers: json['maxUsers'] as int,
      maxTransactionsMonthly: json['maxTransactionsMonthly'] as int,
      multiCurrency: json['multiCurrency'] as bool,
      advancedReports: json['advancedReports'] as bool,
      apiAccess: json['apiAccess'] as bool,
      prioritySupport: json['prioritySupport'] as bool,
      features: json['features'] as Map<String, dynamic>,
    );
  }
}
