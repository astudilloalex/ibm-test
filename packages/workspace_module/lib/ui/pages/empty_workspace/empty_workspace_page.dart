import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:workspace_module/ui/pages/empty_workspace/widgets/empty_state_hero_section.dart';
import 'package:workspace_module/ui/pages/empty_workspace/widgets/features_section.dart';

/// Empty workspace page shown when user has no companies.
///
/// Displays an empty state with information about features
/// and a CTA to view subscription plans.
class EmptyWorkspacePage extends StatelessWidget {
  const EmptyWorkspacePage({super.key, this.suscriptionAvailable = false});

  final bool suscriptionAvailable;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: context.pageHorizontalPadding,
      children: [
        const SizedBox(height: 24.0),
        EmptyStateHeroSection(subscriptionAvailable: suscriptionAvailable),
        const SizedBox(height: 16.0),
        const FeaturesSection(),
        const SizedBox(height: 16.0),
      ],
    );
  }
}
