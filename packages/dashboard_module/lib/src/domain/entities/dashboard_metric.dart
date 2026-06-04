import 'package:dashboard_module/src/domain/value_objects/metric_period.dart';
import 'package:dashboard_module/src/domain/value_objects/metric_trend.dart';
import 'package:equatable/equatable.dart';

class DashboardMetric extends Equatable {
  const DashboardMetric({
    required this.id,
    required this.label,
    required this.value,
    required this.period,
    required this.trend,
    this.description,
  });

  final String id;
  final String label;
  final String value;
  final MetricPeriod period;
  final MetricTrend trend;
  final String? description;

  @override
  List<Object?> get props => <Object?>[
    id,
    label,
    value,
    period,
    trend,
    description,
  ];
}
