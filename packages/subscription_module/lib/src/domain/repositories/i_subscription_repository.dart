import 'package:accrue_directory/accrue_directory.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';

abstract class ISubscriptionRepository {
  /// Fetches the current user's subscription. Returns null (Right) if no subscription exists.
  Future<Either<Failure, Subscription?>> currentSubscription();

  /// Subscribes the user to a specific [planId] using a [paymentMethodId].
  Future<Either<Failure, Subscription>> subscribe({
    required String planId,
    required String paymentMethodId,
  });

  /// Cancels the current subscription.
  Future<Either<Failure, void>> cancelSubscription();
}
