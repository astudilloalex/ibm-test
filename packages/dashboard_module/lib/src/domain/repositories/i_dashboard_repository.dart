import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';

abstract interface class IDashboardRepository {
  Future<DashboardOverview> getOverview();

  Future<DashboardOverview> refreshOverview();
}
