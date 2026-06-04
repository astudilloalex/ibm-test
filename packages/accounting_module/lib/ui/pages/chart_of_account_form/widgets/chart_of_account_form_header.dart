import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountFormHeader extends StatelessWidget {
  const ChartOfAccountFormHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.onCloseRequested,
  });

  final String title;
  final String subtitle;
  final VoidCallback onCloseRequested;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AccrueSpacing.xxl,
        AccrueSpacing.xxl,
        AccrueSpacing.lg,
        AccrueSpacing.lg,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AccrueTypography.titleLarge.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AccrueSpacing.xs),
                Text(
                  subtitle,
                  style: AccrueTypography.bodySmall.copyWith(
                    color: AccrueColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onCloseRequested,
            icon: const Icon(AccrueIcons.close),
          ),
        ],
      ),
    );
  }
}
