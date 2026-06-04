import 'package:dashboard_module/src/domain/entities/dashboard_shortcut.dart';
import 'package:flutter/material.dart';

class DashboardShortcutCard extends StatelessWidget {
  const DashboardShortcutCard({
    super.key,
    required this.shortcut,
  });

  final DashboardShortcut shortcut;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(shortcut.label),
        subtitle: shortcut.description == null
            ? null
            : Text(shortcut.description!),
      ),
    );
  }
}
