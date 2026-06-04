import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountFormCenteredDivider extends StatelessWidget {
  const ChartOfAccountFormCenteredDivider({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(height: 1.0, color: AccrueColors.border)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AccrueSpacing.md),
          child: Text(
            label.toUpperCase(),
            style: AccrueTypography.labelSmall.copyWith(
              color: AccrueColors.textTertiary,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
          ),
        ),
        const Expanded(child: Divider(height: 1.0, color: AccrueColors.border)),
      ],
    );
  }
}
