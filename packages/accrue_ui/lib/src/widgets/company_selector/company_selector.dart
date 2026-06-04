import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/icons/accrue_icons.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:flutter/material.dart';

/// A company item for the [CompanySelector].
class CompanySelectorItem {
  const CompanySelectorItem({
    required this.id,
    required this.name,
    this.logoUrl,
    this.isOwner = false,
  });

  /// Unique identifier for the company.
  final String id;

  /// Display name of the company.
  final String name;

  /// Optional URL to the company's logo.
  final String? logoUrl;

  /// Whether the current user is the owner of this company.
  final bool isOwner;
}

/// Company Selector - A pure presentational dropdown for selecting companies.
///
/// This widget uses slots/callbacks for all data. It has no BLoC dependencies.
///
/// Usage:
/// ```dart
/// CompanySelector(
///   selectedCompany: CompanySelectorItem(id: '1', name: 'Mi Empresa S.A.S.'),
///   companies: [...],
///   onCompanyChanged: (company) {},
/// )
/// ```
class CompanySelector extends StatelessWidget {
  const CompanySelector({
    super.key,
    required this.selectedCompany,
    this.companies = const [],
    this.onCompanyChanged,
    this.onAddCompanyTap,
    this.showAddCompanyOption = false,
    this.addCompanyLabel = 'Crear Empresa',
    this.enabled = true,
  });

  /// The currently selected company.
  final CompanySelectorItem selectedCompany;

  /// List of available companies to select from.
  final List<CompanySelectorItem> companies;

  /// Callback when a different company is selected.
  final ValueChanged<CompanySelectorItem>? onCompanyChanged;

  /// Callback when "Add Company" option is tapped.
  final VoidCallback? onAddCompanyTap;

  /// Whether to show the "Add Company" option in the dropdown.
  final bool showAddCompanyOption;

  /// Label for the "Add Company" option.
  final String addCompanyLabel;

  /// Whether the selector is enabled.
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<CompanySelectorItem?>(
      enabled: enabled,
      tooltip: 'Seleccionar empresa',
      offset: const Offset(0, 48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusMd),
      ),
      color: AccrueColors.surface,
      elevation: 4,
      onSelected: (company) {
        if (company != null) {
          onCompanyChanged?.call(company);
        } else {
          onAddCompanyTap?.call();
        }
      },
      itemBuilder: (context) => [
        // Company list
        ...companies.map(
          (company) => PopupMenuItem<CompanySelectorItem>(
            value: company,
            child: _CompanyMenuItem(
              company: company,
              isSelected: company.id == selectedCompany.id,
            ),
          ),
        ),

        // Divider and add company option
        if (showAddCompanyOption) ...[
          const PopupMenuDivider(),
          PopupMenuItem<CompanySelectorItem?>(
            child: Row(
              children: [
                const Icon(
                  AccrueIcons.addCompany,
                  size: 20,
                  color: AccrueColors.primary,
                ),
                const SizedBox(width: AccrueSpacing.sm),
                Text(
                  addCompanyLabel,
                  style: AccrueTypography.labelMedium.copyWith(
                    color: AccrueColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
      child: _SelectorButton(
        company: selectedCompany,
        enabled: enabled,
      ),
    );
  }
}

class _SelectorButton extends StatelessWidget {
  const _SelectorButton({
    required this.company,
    required this.enabled,
  });

  final CompanySelectorItem company;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AccrueSpacing.md,
        vertical: AccrueSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AccrueColors.surface,
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusMd),
        border: Border.all(
          color: AccrueColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Home icon
          const Icon(
            AccrueIcons.homeFilled,
            size: 20,
            color: AccrueColors.textPrimary,
          ),
          const SizedBox(width: AccrueSpacing.sm),

          // Company name
          Text(
            company.name,
            style: AccrueTypography.titleMedium.copyWith(
              color: enabled
                  ? AccrueColors.textPrimary
                  : AccrueColors.textTertiary,
            ),
          ),

          const SizedBox(width: AccrueSpacing.xs),

          // Dropdown icon
          Icon(
            AccrueIcons.chevronDown,
            size: 20,
            color: enabled
                ? AccrueColors.textSecondary
                : AccrueColors.textTertiary,
          ),
        ],
      ),
    );
  }
}

class _CompanyMenuItem extends StatelessWidget {
  const _CompanyMenuItem({
    required this.company,
    required this.isSelected,
  });

  final CompanySelectorItem company;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Company icon or logo
        if (company.logoUrl != null)
          ClipRRect(
            borderRadius: BorderRadius.circular(AccrueSpacing.radiusSm),
            child: Image.network(
              company.logoUrl!,
              width: 24,
              height: 24,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _buildDefaultIcon(),
            ),
          )
        else
          _buildDefaultIcon(),

        const SizedBox(width: AccrueSpacing.sm),

        // Company name and owner badge
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                company.name,
                style: AccrueTypography.labelMedium.copyWith(
                  color: isSelected
                      ? AccrueColors.primary
                      : AccrueColors.textPrimary,
                  fontWeight: isSelected
                      ? AccrueTypography.semiBold
                      : AccrueTypography.regular,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (company.isOwner)
                Text(
                  'Propietario',
                  style: AccrueTypography.caption.copyWith(
                    color: AccrueColors.textTertiary,
                  ),
                ),
            ],
          ),
        ),

        // Selected indicator
        if (isSelected)
          const Icon(
            AccrueIcons.check,
            size: 18,
            color: AccrueColors.primary,
          ),
      ],
    );
  }

  Widget _buildDefaultIcon() {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: AccrueColors.primarySurface,
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusSm),
      ),
      child: const Icon(
        AccrueIcons.company,
        size: 14,
        color: AccrueColors.primary,
      ),
    );
  }
}
