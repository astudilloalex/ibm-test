import 'package:dashboard_module/src/domain/entities/dashboard_alert.dart';
import 'package:flutter/material.dart';

class DashboardAlertCard extends StatelessWidget {
  const DashboardAlertCard({
    super.key,
    required this.alert,
  });

  final DashboardAlert alert;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(alert.title),
        subtitle: Text(alert.description),
        trailing: alert.actionLabel == null
            ? null
            : Text(alert.actionLabel!),
      ),
    );
  }
}
