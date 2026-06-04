import 'package:dashboard_module/ui/widgets/sections/dashboard_error_section.dart';
import 'package:flutter/material.dart';

class DashboardErrorView extends StatelessWidget {
  const DashboardErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: DashboardErrorSection(
          message: message,
          onRetry: onRetry,
        ),
      ),
    );
  }
}
