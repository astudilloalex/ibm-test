import 'package:dashboard_module/ui/widgets/sections/dashboard_empty_section.dart';
import 'package:flutter/material.dart';

class DashboardEmptyView extends StatelessWidget {
  const DashboardEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: DashboardEmptySection(
          title: 'No dashboard data',
          message: 'The dashboard module is scaffolded and ready for data wiring.',
        ),
      ),
    );
  }
}
