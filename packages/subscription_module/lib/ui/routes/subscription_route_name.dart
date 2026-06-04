import 'package:accrue_core/accrue_core.dart';

abstract class SubscriptionRouteName {
  const SubscriptionRouteName._();

  static const String plans = AccrueRouteName.subscriptionPlans;
}

abstract class SubscriptionRoutePath {
  const SubscriptionRoutePath._();

  static const String plans = AccrueRoutePath.subscriptionPlans;
}
