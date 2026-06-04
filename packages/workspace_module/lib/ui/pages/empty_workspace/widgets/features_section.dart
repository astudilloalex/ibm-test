import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:workspace_module/app/app_asset.dart';
import 'package:workspace_module/ui/pages/empty_workspace/widgets/feature_info_card.dart';

/// Features section displaying a grid of feature cards.
///
/// Shows the three main features: Company Management, Security, and Support.
/// Layout is responsive - 3 columns on desktop, 1 column on mobile.
class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    double getWidth() {
      if (context.isTabletScreen) {
        return (context.screenWidth -
                (context.pageHorizontalPadding.horizontal + 16.0)) /
            2;
      }
      if (context.screenWidth > AccrueBreakpoints.maxContentWidth) {
        return (AccrueBreakpoints.maxContentWidth - 32.0) / 3;
      }
      return (context.screenWidth - 64.0) / 3;
    }

    return AccrueResponsiveBuilder(
      mobile: (context) {
        return const Column(
          spacing: 16.0,
          children: [
            _ManageYourCompanyTile(width: double.infinity),
            _SecureDataTile(width: double.infinity),
            _SupportAndAssistanceTile(width: double.infinity),
          ],
        );
      },
      tablet: (context) {
        return Wrap(
          spacing: 16.0,
          runSpacing: 16.0,
          children: [
            _ManageYourCompanyTile(width: getWidth()),
            _SecureDataTile(width: getWidth()),
            _SupportAndAssistanceTile(width: getWidth()),
          ],
        );
      },
      desktop: (context) {
        return Row(
          spacing: 16.0,
          children: [
            _ManageYourCompanyTile(width: getWidth()),
            _SecureDataTile(width: getWidth()),
            _SupportAndAssistanceTile(width: getWidth()),
          ],
        );
      },
    );
  }
}

class _ManageYourCompanyTile extends StatelessWidget {
  const _ManageYourCompanyTile({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return SizedBox(
      width: width,
      child: FeatureInfoCard(
        iconWidget: Image.asset(AppAsset.manageYourCompanyIcon, width: 75.0),
        title: l10n.manageYourCompany,
        description: l10n.manageCompanyDescription,
      ),
    );
  }
}

class _SecureDataTile extends StatelessWidget {
  const _SecureDataTile({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return SizedBox(
      width: width,
      child: FeatureInfoCard(
        iconWidget: Image.asset(AppAsset.secureDataIcon, width: 75.0),
        title: l10n.secureData,
        description: l10n.secureDataDescription,
      ),
    );
  }
}

class _SupportAndAssistanceTile extends StatelessWidget {
  const _SupportAndAssistanceTile({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return SizedBox(
      width: width,
      child: FeatureInfoCard(
        iconWidget: Image.asset(AppAsset.supportAndAssistanceIcon, width: 75.0),
        title: l10n.supportAndAssistance,
        description: l10n.supportDescription,
      ),
    );
  }
}
