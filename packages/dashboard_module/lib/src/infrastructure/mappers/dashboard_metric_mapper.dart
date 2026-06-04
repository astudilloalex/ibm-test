import 'package:dashboard_module/src/domain/entities/dashboard_metric.dart';
import 'package:dashboard_module/src/domain/value_objects/metric_period.dart';
import 'package:dashboard_module/src/domain/value_objects/metric_trend.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_metric_dto.dart';

final class DashboardMetricMapper {
  const DashboardMetricMapper._();

  static DashboardMetric fromDto(DashboardMetricDto dto) {
    return DashboardMetric(
      id: dto.id,
      label: dto.label,
      value: dto.value,
      period: _resolvePeriod(dto.period),
      trend: MetricTrend(
        direction: _resolveDirection(dto.trendDirection),
        percentage: dto.trendPercentage,
      ),
      description: dto.description,
    );
  }

  static MetricPeriod _resolvePeriod(String value) {
    switch (value) {
      case 'today':
        return MetricPeriod.today;
      case 'week':
        return MetricPeriod.week;
      case 'quarter':
        return MetricPeriod.quarter;
      case 'year':
        return MetricPeriod.year;
      case 'custom':
        return MetricPeriod.custom;
      default:
        return MetricPeriod.month;
    }
  }

  static MetricTrendDirection _resolveDirection(String value) {
    switch (value) {
      case 'up':
        return MetricTrendDirection.up;
      case 'down':
        return MetricTrendDirection.down;
      default:
        return MetricTrendDirection.neutral;
    }
  }
}
