import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';
import 'package:dashboard_module/ui/widgets/sections/dashboard_alerts_section.dart';
import 'package:dashboard_module/ui/widgets/sections/dashboard_metrics_section.dart';
import 'package:dashboard_module/ui/widgets/sections/dashboard_shortcuts_section.dart';
import 'package:flutter/material.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({
    super.key,
    required this.overview,
  });

  final DashboardOverview overview;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (overview.metrics.isNotEmpty) ...<Widget>[
          DashboardMetricsSection(metrics: overview.metrics),
          const SizedBox(height: 24),
        ],
        if (overview.alerts.isNotEmpty) ...<Widget>[
          DashboardAlertsSection(alerts: overview.alerts),
          const SizedBox(height: 24),
        ],
        if (overview.shortcuts.isNotEmpty)
          DashboardShortcutsSection(shortcuts: overview.shortcuts),
      ],
    );
  }
}
