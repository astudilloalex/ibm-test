import 'package:dashboard_module/src/domain/entities/dashboard_section.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_section_dto.dart';

final class DashboardSectionMapper {
  const DashboardSectionMapper._();

  static DashboardSection fromDto(DashboardSectionDto dto) {
    return DashboardSection(
      id: dto.id,
      title: dto.title,
      type: _resolveType(dto.type),
      description: dto.description,
    );
  }

  static DashboardSectionType _resolveType(String value) {
    switch (value) {
      case 'alerts':
        return DashboardSectionType.alerts;
      case 'shortcuts':
        return DashboardSectionType.shortcuts;
      case 'custom':
        return DashboardSectionType.custom;
      default:
        return DashboardSectionType.metrics;
    }
  }
}
