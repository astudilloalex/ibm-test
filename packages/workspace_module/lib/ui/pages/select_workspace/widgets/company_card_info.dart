import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

/// Displays company name, razón social, and ID number.
class CompanyCardInfo extends StatelessWidget {
  const CompanyCardInfo({
    super.key,
    required this.tradename,
    this.socialReason,
    required this.idCard,
  });

  final String tradename;
  final String? socialReason;
  final String idCard;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tradename.toUpperCase(),
          style: AccrueTypography.titleMedium.copyWith(
            fontWeight: AccrueTypography.bold,
            color: AccrueColors.textPrimary,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: AccrueSpacing.xs),
        if (socialReason != null && socialReason!.isNotEmpty)
          Text(
            '${l10n.socialReasonLabel}: $socialReason',
            style: AccrueTypography.bodySmall.copyWith(
              color: AccrueColors.textSecondary,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        Text(
          '${l10n.idLabel}: $idCard',
          style: AccrueTypography.bodySmall.copyWith(
            color: AccrueColors.textSecondary,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
