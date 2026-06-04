import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/src/domain/entities/subscription.dart';
import 'package:subscription_module/src/domain/repositories/i_subscription_repository.dart';
import 'package:subscription_module/src/infrastructure/mappers/subscription_mapper.dart';

class HttpSubscriptionRepository
    with ApiHandlerMixin
    implements ISubscriptionRepository {
  const HttpSubscriptionRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, Subscription?>> currentSubscription() {
    return performApiCall<Subscription?>(() async {
      try {
        final response = await _client.get<Map<String, dynamic>>(
          '/api/v1/subscription/current',
        );
        if (response['data'] == null) return null;
        return SubscriptionMapper.fromJson(
          response['data'] as Map<String, dynamic>,
        );
      } catch (e) {
        // Assume 404 implies no subscription, depending on backend.
        // For now, let's treat it strictly. If backend returns null or 404 for no sub:
        // Adjust logic based on real backend behavior.
        rethrow;
      }
    });
  }

  @override
  Future<Either<Failure, Subscription>> subscribe({
    required String planId,
    required String paymentMethodId,
  }) {
    return performApiCall<Subscription>(() async {
      final response = await _client.post<Map<String, dynamic>>(
        '/api/v1/subscription-plan/all',
        data: {'planId': planId, 'paymentMethodId': paymentMethodId},
      );
      return SubscriptionMapper.fromJson(response);
    });
  }

  @override
  Future<Either<Failure, void>> cancelSubscription() {
    return performApiCall<void>(() async {
      await _client.post('/api/v1/subscriptions/cancel');
    });
  }
}
