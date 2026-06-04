import 'package:dashboard_module/src/domain/entities/dashboard_metric.dart';
import 'package:flutter/material.dart';

class DashboardMetricCard extends StatelessWidget {
  const DashboardMetricCard({
    super.key,
    required this.metric,
  });

  final DashboardMetric metric;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(metric.label, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(metric.value, style: Theme.of(context).textTheme.headlineSmall),
            if (metric.description != null) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                metric.description!,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
