import 'package:equatable/equatable.dart';

class SubscriptionPlan extends Equatable {
  const SubscriptionPlan({
    required this.code,
    required this.name,
    this.description,
    required this.monthlyPrice,
    required this.yearlyPrice,
    required this.maxCompanies,
    required this.maxUsers,
    required this.maxTransactionsMonthly,
    required this.multiCurrency,
    required this.advancedReports,
    required this.apiAccess,
    required this.prioritySupport,
    this.features = const <String, dynamic>{},
  });

  final String code;
  final String name;
  final String? description;
  final double monthlyPrice;
  final double yearlyPrice;
  final int maxCompanies;
  final int maxUsers;
  final int maxTransactionsMonthly;
  final bool multiCurrency;
  final bool advancedReports;
  final bool apiAccess;
  final bool prioritySupport;
  final Map<String, dynamic> features;

  @override
  List<Object?> get props => [
    code,
    name,
    description,
    monthlyPrice,
    yearlyPrice,
    maxCompanies,
    maxUsers,
    maxTransactionsMonthly,
    multiCurrency,
    advancedReports,
    apiAccess,
    prioritySupport,
    features,
  ];
}
