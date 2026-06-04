import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

/// Header section for the Create Company page.
///
/// Displays a back navigation link, title "Nueva Empresa",
/// and a descriptive subtitle.
class CreateCompanyHeader extends StatelessWidget {
  const CreateCompanyHeader({super.key, required this.onBack});

  /// Callback when the back button is pressed.
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton.icon(
          onPressed: onBack,
          icon: Icon(Icons.adaptive.arrow_back_outlined),
          label: Text(l10n.back),
        ),
        const SizedBox(height: AccrueSpacing.lg),
        Text(
          l10n.newCompany,
          style: AccrueTypography.headlineSmall.copyWith(
            color: Theme.of(
              context,
            ).extension<AppColorExtension>()?.textPrimary,
          ),
        ),
        const SizedBox(height: AccrueSpacing.xs),
        Text(
          l10n.enterCompanyDetailsDescription,
          style: AccrueTypography.bodyMedium.copyWith(
            color: Theme.of(
              context,
            ).extension<AppColorExtension>()?.textSecondary,
          ),
        ),
      ],
    );
  }
}
