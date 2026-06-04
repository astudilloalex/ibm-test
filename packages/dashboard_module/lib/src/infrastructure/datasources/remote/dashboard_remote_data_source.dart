import 'package:dashboard_module/src/infrastructure/dtos/dashboard_overview_dto.dart';

abstract interface class DashboardRemoteDataSource {
  Future<DashboardOverviewDto> fetchOverview();
}
