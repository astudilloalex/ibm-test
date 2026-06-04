class DashboardAlertDto {
  const DashboardAlertDto({
    required this.id,
    required this.title,
    required this.description,
    required this.severity,
    this.actionLabel,
  });

  final String id;
  final String title;
  final String description;
  final String severity;
  final String? actionLabel;
}
