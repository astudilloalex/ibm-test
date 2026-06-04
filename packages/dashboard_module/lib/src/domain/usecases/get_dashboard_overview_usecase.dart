import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';
import 'package:dashboard_module/src/domain/repositories/i_dashboard_repository.dart';

class GetDashboardOverviewUseCase {
  const GetDashboardOverviewUseCase(this._repository);

  final IDashboardRepository _repository;

  Future<DashboardOverview> call() {
    return _repository.getOverview();
  }
}
