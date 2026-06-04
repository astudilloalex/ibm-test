import 'package:dashboard_module/src/domain/entities/dashboard_shortcut.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_shortcut_dto.dart';

final class DashboardShortcutMapper {
  const DashboardShortcutMapper._();

  static DashboardShortcut fromDto(DashboardShortcutDto dto) {
    return DashboardShortcut(
      id: dto.id,
      label: dto.label,
      route: dto.route,
      description: dto.description,
    );
  }
}
