class DashboardSectionDto {
  const DashboardSectionDto({
    required this.id,
    required this.title,
    required this.type,
    this.description,
  });

  final String id;
  final String title;
  final String type;
  final String? description;
}
