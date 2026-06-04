import 'package:dashboard_module/src/infrastructure/dtos/dashboard_alert_dto.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_metric_dto.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_section_dto.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_shortcut_dto.dart';

class DashboardOverviewDto {
  const DashboardOverviewDto({
    required this.title,
    required this.subtitle,
    required this.metrics,
    required this.alerts,
    required this.shortcuts,
    required this.sections,
    required this.lastUpdatedAt,
  });

  final String title;
  final String subtitle;
  final List<DashboardMetricDto> metrics;
  final List<DashboardAlertDto> alerts;
  final List<DashboardShortcutDto> shortcuts;
  final List<DashboardSectionDto> sections;
  final DateTime? lastUpdatedAt;
}
