import 'package:dashboard_module/src/infrastructure/dtos/dashboard_overview_dto.dart';

abstract interface class DashboardCacheDataSource {
  Future<DashboardOverviewDto?> readOverview();

  Future<void> saveOverview(DashboardOverviewDto overview);

  Future<void> clear();
}
