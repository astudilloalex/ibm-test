import 'package:dashboard_module/src/domain/entities/dashboard_alert.dart';
import 'package:dashboard_module/ui/widgets/cards/dashboard_alert_card.dart';
import 'package:flutter/material.dart';

class DashboardAlertsSection extends StatelessWidget {
  const DashboardAlertsSection({
    super.key,
    required this.alerts,
  });

  final List<DashboardAlert> alerts;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('Alerts', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        ...alerts.map((alert) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: DashboardAlertCard(alert: alert),
        )),
      ],
    );
  }
}
