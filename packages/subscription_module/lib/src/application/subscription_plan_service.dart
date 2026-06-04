import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';
import 'package:subscription_module/src/domain/repositories/i_subscription_plan_repository.dart';

class SubscriptionPlanService {
  const SubscriptionPlanService(this._repository);

  final ISubscriptionPlanRepository _repository;
  static const String className = 'SubscriptionPlanService';

  Future<Either<Failure, List<SubscriptionPlan>>> getAll() async {
    try {
      return await _repository.findAll();
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorGettingSubscriptionPlans,
        error: e,
        stackTrace: stackTrace,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorGettingSubscriptionPlans,
          message: e.toString(),
          error: e,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, SubscriptionPlan>> getByCode(String code) async {
    try {
      return await _repository.findByCode(code);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorGettingSubscriptionPlanByCode,
        error: e,
        stackTrace: stackTrace,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorGettingSubscriptionPlanByCode,
          message: e.toString(),
          error: e,
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
