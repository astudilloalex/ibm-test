import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';

final class DashboardViewModelMapper {
  const DashboardViewModelMapper._();

  static String resolveTitle(DashboardOverview overview) {
    return overview.title.isEmpty ? 'Dashboard' : overview.title;
  }

  static String? resolveSubtitle(DashboardOverview overview) {
    return overview.subtitle.isEmpty ? null : overview.subtitle;
  }
}
