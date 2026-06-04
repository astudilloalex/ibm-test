class DashboardShortcutDto {
  const DashboardShortcutDto({
    required this.id,
    required this.label,
    required this.route,
    this.description,
  });

  final String id;
  final String label;
  final String route;
  final String? description;
}
