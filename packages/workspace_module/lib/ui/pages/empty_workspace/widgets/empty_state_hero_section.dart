import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:subscription_module/subscription_module.dart';
import 'package:workspace_module/app/app_asset.dart';
import 'package:workspace_module/ui/routes/workspace_route_name.dart';

/// Hero section for the empty workspace page.
///
/// Contains the illustration, title, description, and CTA button.
/// This is the main focal point of the empty state.
class EmptyStateHeroSection extends StatelessWidget {
  const EmptyStateHeroSection({super.key, this.subscriptionAvailable = false});

  final bool subscriptionAvailable;

  @override
  Widget build(BuildContext context) {
    void onViewPlans() {
      if (subscriptionAvailable) {
        context.goNamed(WorkspaceRouteName.createCompany);
        return;
      }
      context.goNamed(SubscriptionRouteName.plans);
    }

    return AccrueResponsiveBuilder(
      mobile: (context) => _Mobile(
        onViewPlans: onViewPlans,
        subscriptionAvailable: subscriptionAvailable,
      ),
      tablet: (context) => _Tablet(
        onViewPlans: onViewPlans,
        subscriptionAvailable: subscriptionAvailable,
      ),
      desktop: (context) => _Desktop(
        onViewPlans: onViewPlans,
        subscriptionAvailable: subscriptionAvailable,
      ),
    );
  }
}

/// Mobile-specific implementation of the empty state hero section.
class _Mobile extends StatelessWidget {
  const _Mobile({
    required this.onViewPlans,
    required this.subscriptionAvailable,
  });

  final VoidCallback onViewPlans;
  final bool subscriptionAvailable;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Column(
          spacing: 16.0,
          children: [
            Image.asset(AppAsset.workspaceEmptyIllustration, width: 150.0.w),
            Text(
              l10n.noCompanyCreatedYet,
              style: TextStyle(
                fontSize: 15.0.sp.clamp(16.0, 40.0),
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              subscriptionAvailable
                  ? l10n.createYourFirstCompanyToStartUsingAccrue
                  : l10n.companyRequiresSubscription,
              style: TextStyle(fontSize: 10.0.sp.clamp(16.0, 20.0)),
            ),
            FilledButton(
              onPressed: onViewPlans,
              child: Text(
                subscriptionAvailable
                    ? l10n.createCompany
                    : l10n.viewSubscriptionPlans,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Tablet-specific implementation of the empty state hero section.
class _Tablet extends StatelessWidget {
  const _Tablet({
    required this.onViewPlans,
    required this.subscriptionAvailable,
  });

  final VoidCallback onViewPlans;
  final bool subscriptionAvailable;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Row(
          children: [
            Image.asset(AppAsset.workspaceEmptyIllustration, width: 75.0.w),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                spacing: 16.0,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.noCompanyCreatedYet,
                    style: TextStyle(
                      fontSize: 18.0.sp.clamp(16.0, 28.0),
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  Text(
                    subscriptionAvailable
                        ? l10n.createYourFirstCompanyToStartUsingAccrue
                        : l10n.companyRequiresSubscription,
                    style: TextStyle(fontSize: 8.0.sp.clamp(16.0, 20.0)),
                  ),
                  FilledButton(
                    onPressed: onViewPlans,
                    child: Text(
                      subscriptionAvailable
                          ? l10n.createCompany
                          : l10n.viewSubscriptionPlans,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Desktop-specific implementation of the empty state hero section.
class _Desktop extends StatelessWidget {
  const _Desktop({
    required this.onViewPlans,
    required this.subscriptionAvailable,
  });

  final VoidCallback onViewPlans;
  final bool subscriptionAvailable;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: EdgeInsets.all(16.0.r),
        child: Row(
          children: [
            Image.asset(AppAsset.workspaceEmptyIllustration, width: 75.0.w),
            const SizedBox(width: 16.0),
            Expanded(
              child: Column(
                spacing: 16.0,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.noCompanyCreatedYet,
                    style: TextStyle(
                      fontSize: 18.0.sp.clamp(16.0, 40.0),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    subscriptionAvailable
                        ? l10n.createYourFirstCompanyToStartUsingAccrue
                        : l10n.companyRequiresSubscription,
                    style: TextStyle(fontSize: 5.0.sp.clamp(16.0, 28.0)),
                  ),
                  FilledButton(
                    onPressed: onViewPlans,
                    child: Text(
                      subscriptionAvailable
                          ? l10n.createCompany
                          : l10n.viewSubscriptionPlans,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
