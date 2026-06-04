import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';
import 'package:subscription_module/src/domain/repositories/i_subscription_repository.dart';

class SubscriptionService {
  const SubscriptionService(this._repository);

  final ISubscriptionRepository _repository;
  static const String className = 'SubscriptionService';

  Future<Either<Failure, Subscription?>> getCurrentSubscription() async {
    try {
      return await _repository.currentSubscription();
    } catch (e, stackTrace) {
      AppLogging.I.error(
        'Error getting current subscription',
        error: e,
        stackTrace: stackTrace,
        name: className,
      );
      return Left(
        ServiceFailure(
          message: 'Error getting current subscription',
          error: e,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, Subscription>> subscribe({
    required String planId,
    required String paymentMethodId,
  }) async {
    try {
      return await _repository.subscribe(
        planId: planId,
        paymentMethodId: paymentMethodId,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        'Error subscribing to plan',
        error: e,
        stackTrace: stackTrace,
        name: className,
      );
      return Left(
        ServiceFailure(
          message: 'Error subscribing to plan',
          error: e,
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
