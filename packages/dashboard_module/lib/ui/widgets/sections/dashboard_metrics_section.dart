import 'package:dashboard_module/src/domain/entities/dashboard_metric.dart';
import 'package:dashboard_module/ui/widgets/cards/dashboard_metric_card.dart';
import 'package:flutter/material.dart';

class DashboardMetricsSection extends StatelessWidget {
  const DashboardMetricsSection({
    super.key,
    required this.metrics,
  });

  final List<DashboardMetric> metrics;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('Metrics', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: metrics
              .map((metric) => SizedBox(
                    width: 240,
                    child: DashboardMetricCard(metric: metric),
                  ))
              .toList(growable: false),
        ),
      ],
    );
  }
}
