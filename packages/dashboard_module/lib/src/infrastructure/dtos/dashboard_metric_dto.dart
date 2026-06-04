class DashboardMetricDto {
  const DashboardMetricDto({
    required this.id,
    required this.label,
    required this.value,
    required this.period,
    required this.trendDirection,
    this.trendPercentage,
    this.description,
  });

  final String id;
  final String label;
  final String value;
  final String period;
  final String trendDirection;
  final double? trendPercentage;
  final String? description;
}
