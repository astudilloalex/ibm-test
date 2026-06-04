import 'package:dashboard_module/src/domain/entities/dashboard_alert.dart';
import 'package:dashboard_module/src/infrastructure/dtos/dashboard_alert_dto.dart';

final class DashboardAlertMapper {
  const DashboardAlertMapper._();

  static DashboardAlert fromDto(DashboardAlertDto dto) {
    return DashboardAlert(
      id: dto.id,
      title: dto.title,
      description: dto.description,
      severity: _resolveSeverity(dto.severity),
      actionLabel: dto.actionLabel,
    );
  }

  static DashboardAlertSeverity _resolveSeverity(String value) {
    switch (value) {
      case 'warning':
        return DashboardAlertSeverity.warning;
      case 'critical':
        return DashboardAlertSeverity.critical;
      default:
        return DashboardAlertSeverity.info;
    }
  }
}
