import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/src/domain/entities/subscription_plan.dart';
import 'package:subscription_module/src/domain/repositories/i_subscription_plan_repository.dart';
import 'package:subscription_module/src/infrastructure/mappers/subscription_plan_mapper.dart';

class HttpSubscriptionPlanRepository
    with ApiHandlerMixin
    implements ISubscriptionPlanRepository {
  const HttpSubscriptionPlanRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, List<SubscriptionPlan>>> findAll() {
    return performApiCall<List<SubscriptionPlan>>(() async {
      final response = await _client.get<Map<String, dynamic>>(
        '/api/v1/subscription-plan/all',
      );
      return (response['data'] as List<dynamic>)
          .map(
            (e) => SubscriptionPlanMapper.fromJson(e as Map<String, dynamic>),
          )
          .toList();
    });
  }

  @override
  Future<Either<Failure, SubscriptionPlan>> findByCode(String code) {
    return performApiCall<SubscriptionPlan>(() async {
      final response = await _client.get<Map<String, dynamic>>(
        '/api/v1/subscription-plan/$code',
      );
      return SubscriptionPlanMapper.fromJson(response);
    });
  }
}
