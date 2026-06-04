import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_overview_dto.dart';
import 'package:dashboard_module/src/infrastructure/mappers/dashboard_alert_mapper.dart';
import 'package:dashboard_module/src/infrastructure/mappers/dashboard_metric_mapper.dart';
import 'package:dashboard_module/src/infrastructure/mappers/dashboard_section_mapper.dart';
import 'package:dashboard_module/src/infrastructure/mappers/dashboard_shortcut_mapper.dart';

final class DashboardOverviewMapper {
  const DashboardOverviewMapper._();

  static DashboardOverview fromDto(DashboardOverviewDto dto) {
    return DashboardOverview(
      title: dto.title,
      subtitle: dto.subtitle,
      metrics: dto.metrics
          .map(DashboardMetricMapper.fromDto)
          .toList(growable: false),
      alerts: dto.alerts
          .map(DashboardAlertMapper.fromDto)
          .toList(growable: false),
      shortcuts: dto.shortcuts
          .map(DashboardShortcutMapper.fromDto)
          .toList(growable: false),
      sections: dto.sections
          .map(DashboardSectionMapper.fromDto)
          .toList(growable: false),
      lastUpdatedAt: dto.lastUpdatedAt,
    );
  }
}
