import 'package:equatable/equatable.dart';

class DashboardAlert extends Equatable {
  const DashboardAlert({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    this.actionLabel,
  });

  final String id;
  final String title;
  final String description;
  final DashboardAlertSeverity severity;
  final String? actionLabel;

  @override
  List<Object?> get props => <Object?>[
    id,
    title,
    description,
    severity,
    actionLabel,
  ];
}

enum DashboardAlertSeverity { info, warning, critical }
