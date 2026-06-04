import 'package:equatable/equatable.dart';

class MetricTrend extends Equatable {
  const MetricTrend({
    required this.direction,
    this.percentage,
    this.label,
  });

  final MetricTrendDirection direction;
  final double? percentage;
  final String? label;

  @override
  List<Object?> get props => <Object?>[direction, percentage, label];
}

enum MetricTrendDirection { up, down, neutral }
