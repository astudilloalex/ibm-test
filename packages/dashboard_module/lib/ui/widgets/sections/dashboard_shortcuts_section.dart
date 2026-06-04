import 'package:dashboard_module/src/domain/entities/dashboard_shortcut.dart';
import 'package:dashboard_module/ui/widgets/cards/dashboard_shortcut_card.dart';
import 'package:flutter/material.dart';

class DashboardShortcutsSection extends StatelessWidget {
  const DashboardShortcutsSection({
    super.key,
    required this.shortcuts,
  });

  final List<DashboardShortcut> shortcuts;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('Shortcuts', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: shortcuts
              .map((shortcut) => SizedBox(
                    width: 240,
                    child: DashboardShortcutCard(shortcut: shortcut),
                  ))
              .toList(growable: false),
        ),
      ],
    );
  }
}
