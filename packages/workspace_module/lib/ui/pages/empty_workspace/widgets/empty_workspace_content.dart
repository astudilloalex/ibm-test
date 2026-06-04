import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class EmptyWorkspaceContent extends StatelessWidget {
  const EmptyWorkspaceContent({super.key, required this.onCreateWorkspace});

  final VoidCallback onCreateWorkspace;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: EmptyStateWidget(
        // TODO: Replace with suitable illustration or asset
        illustration: const EmptyStateIllustration(
          icon: Icons.work_outline,
          badgeIcon: Icons.add,
        ),
        // TODO: Use l10n
        title: 'No workspaces found',
        description: 'You are not a member of any workspace yet.',
        actionLabel: 'Create Workspace',
        onActionTap: onCreateWorkspace,
      ),
    );
  }
}
