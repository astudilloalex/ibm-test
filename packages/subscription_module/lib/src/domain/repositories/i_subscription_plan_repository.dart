import 'package:accrue_directory/accrue_directory.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';

/// Repository interface for subscription plan operations.
abstract class ISubscriptionPlanRepository {
  /// Fetches all available subscription plans.
  Future<Either<Failure, List<SubscriptionPlan>>> findAll();

  /// Fetches a specific subscription plan by its [code].
  Future<Either<Failure, SubscriptionPlan>> findByCode(String code);
}
