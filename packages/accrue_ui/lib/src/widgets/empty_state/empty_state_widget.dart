import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:flutter/material.dart';

/// Empty State Widget - A pure presentational widget for empty/no-data states.
///
/// This widget uses slots/callbacks for all data. It has no BLoC dependencies.
///
/// Usage:
/// ```dart
/// EmptyStateWidget(
///   illustration: Image.asset('assets/empty_building.png'),
///   title: 'Aún no tienes ninguna empresa creada',
///   description: 'Crea tu primera empresa para empezar a usar Accrue.',
///   actionLabel: 'Crear Empresa',
///   onActionTap: () {},
/// )
/// ```
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    this.illustration,
    required this.title,
    this.description,
    this.actionLabel,
    this.onActionTap,
    this.secondaryActionLabel,
    this.onSecondaryActionTap,
    this.padding,
    this.maxWidth = 400,
    this.illustrationSize = 200,
  });

  /// Optional illustration widget (usually an Image or Lottie animation).
  final Widget? illustration;

  /// Title text.
  final String title;

  /// Optional description text.
  final String? description;

  /// Label for the primary action button.
  final String? actionLabel;

  /// Callback when the primary action button is tapped.
  final VoidCallback? onActionTap;

  /// Label for the secondary action button.
  final String? secondaryActionLabel;

  /// Callback when the secondary action button is tapped.
  final VoidCallback? onSecondaryActionTap;

  /// Custom padding for the widget.
  final EdgeInsetsGeometry? padding;

  /// Maximum width of the content.
  final double maxWidth;

  /// Size constraint for the illustration.
  final double illustrationSize;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth),
        padding: padding ?? const EdgeInsets.all(AccrueSpacing.sectionPadding),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Illustration
            if (illustration != null) ...[
              SizedBox(
                height: illustrationSize,
                child: illustration,
              ),
              const SizedBox(height: AccrueSpacing.xxl),
            ],

            // Title
            Text(
              title,
              style: AccrueTypography.headlineSmall.copyWith(
                color: AccrueColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),

            // Description
            if (description != null) ...[
              const SizedBox(height: AccrueSpacing.sm),
              Text(
                description!,
                style: AccrueTypography.bodyMedium.copyWith(
                  color: AccrueColors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],

            // Primary action button
            if (actionLabel != null && onActionTap != null) ...[
              const SizedBox(height: AccrueSpacing.xxl),
              ElevatedButton(
                onPressed: onActionTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AccrueColors.primary,
                  foregroundColor: AccrueColors.textOnPrimary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AccrueSpacing.buttonHorizontalPadding,
                    vertical: AccrueSpacing.buttonVerticalPadding,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      AccrueSpacing.buttonRadius,
                    ),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  actionLabel!,
                  style: AccrueTypography.button,
                ),
              ),
            ],

            // Secondary action button
            if (secondaryActionLabel != null &&
                onSecondaryActionTap != null) ...[
              const SizedBox(height: AccrueSpacing.md),
              TextButton(
                onPressed: onSecondaryActionTap,
                style: TextButton.styleFrom(
                  foregroundColor: AccrueColors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AccrueSpacing.lg,
                    vertical: AccrueSpacing.sm,
                  ),
                ),
                child: Text(
                  secondaryActionLabel!,
                  style: AccrueTypography.labelLarge.copyWith(
                    color: AccrueColors.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A pre-styled placeholder illustration for empty states.
///
/// Can be used when no custom illustration is available.
class EmptyStateIllustration extends StatelessWidget {
  const EmptyStateIllustration({
    super.key,
    this.icon,
    this.size = 120,
    this.iconColor,
    this.backgroundColor,
    this.showBadge = true,
    this.badgeIcon,
  });

  /// The main icon to display.
  final IconData? icon;

  /// Size of the illustration container.
  final double size;

  /// Color of the icon.
  final Color? iconColor;

  /// Background color of the illustration.
  final Color? backgroundColor;

  /// Whether to show a status badge.
  final bool showBadge;

  /// Icon for the badge (defaults to check).
  final IconData? badgeIcon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          Container(
            width: size * 0.8,
            height: size * 0.8,
            decoration: BoxDecoration(
              color: backgroundColor ?? AccrueColors.primarySurface,
              shape: BoxShape.circle,
            ),
          ),

          // Main icon
          Icon(
            icon ?? Icons.business_outlined,
            size: size * 0.4,
            color: iconColor ?? AccrueColors.primary,
          ),

          // Badge
          if (showBadge)
            Positioned(
              right: size * 0.15,
              bottom: size * 0.15,
              child: Container(
                width: size * 0.25,
                height: size * 0.25,
                decoration: const BoxDecoration(
                  color: AccrueColors.success,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  badgeIcon ?? Icons.check,
                  size: size * 0.15,
                  color: AccrueColors.white,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Variant for "no subscription" state with a "+" badge.
class NoSubscriptionIllustration extends StatelessWidget {
  const NoSubscriptionIllustration({
    super.key,
    this.size = 120,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return EmptyStateIllustration(
      icon: Icons.business_outlined,
      size: size,
      badgeIcon: Icons.add,
    );
  }
}
