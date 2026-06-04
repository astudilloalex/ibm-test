import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

/// Small badge showing "Activa" (green) or "Inactiva" (gray).
class CompanyStatusBadge extends StatelessWidget {
  const CompanyStatusBadge({super.key, required this.isActive});

  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AccrueSpacing.sm,
        vertical: AccrueSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: isActive ? AccrueColors.successLight : AccrueColors.border,
        borderRadius: BorderRadius.circular(AccrueSpacing.badgeRadius),
      ),
      child: Text(
        isActive ? l10n.active : l10n.inactive,
        style: AccrueTypography.labelSmall.copyWith(
          color: isActive ? AccrueColors.success : AccrueColors.textSecondary,
          fontWeight: AccrueTypography.semiBold,
        ),
      ),
    );
  }
}
