import 'package:dashboard_module/src/domain/entities/dashboard_alert.dart';
import 'package:dashboard_module/src/domain/entities/dashboard_metric.dart';
import 'package:dashboard_module/src/domain/entities/dashboard_section.dart';
import 'package:dashboard_module/src/domain/entities/dashboard_shortcut.dart';
import 'package:equatable/equatable.dart';

class DashboardOverview extends Equatable {
  const DashboardOverview({
    this.title = '',
    this.subtitle = '',
    this.metrics = const <DashboardMetric>[],
    this.alerts = const <DashboardAlert>[],
    this.shortcuts = const <DashboardShortcut>[],
    this.sections = const <DashboardSection>[],
    this.lastUpdatedAt,
  });

  final String title;
  final String subtitle;
  final List<DashboardMetric> metrics;
  final List<DashboardAlert> alerts;
  final List<DashboardShortcut> shortcuts;
  final List<DashboardSection> sections;
  final DateTime? lastUpdatedAt;

  bool get isEmpty =>
      metrics.isEmpty &&
      alerts.isEmpty &&
      shortcuts.isEmpty &&
      sections.isEmpty;

  @override
  List<Object?> get props => <Object?>[
    title,
    subtitle,
    metrics,
    alerts,
    shortcuts,
    sections,
    lastUpdatedAt,
  ];
}
