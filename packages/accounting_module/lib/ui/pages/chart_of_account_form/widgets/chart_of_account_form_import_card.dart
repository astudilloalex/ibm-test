import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class ChartOfAccountFormImportCard extends StatelessWidget {
  const ChartOfAccountFormImportCard({
    super.key,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onTap,
  });

  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AccrueSpacing.radiusXl),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AccrueSpacing.xxl),
        decoration: BoxDecoration(
          color: AccrueColors.background,
          borderRadius: BorderRadius.circular(AccrueSpacing.radiusXl),
          border: Border.all(color: AccrueColors.border),
        ),
        child: Column(
          children: [
            Container(
              width: 52.0,
              height: 52.0,
              decoration: const BoxDecoration(
                color: AccrueColors.successLight,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.table_view_rounded,
                color: AccrueColors.success,
              ),
            ),
            const SizedBox(height: AccrueSpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AccrueTypography.titleMedium.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AccrueSpacing.sm),
            Text(
              description,
              textAlign: TextAlign.center,
              style: AccrueTypography.bodySmall.copyWith(
                color: AccrueColors.textSecondary,
              ),
            ),
            const SizedBox(height: AccrueSpacing.lg),
            TextButton.icon(
              onPressed: onTap,
              icon: const Icon(AccrueIcons.upload, size: 18.0),
              label: Text(buttonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
