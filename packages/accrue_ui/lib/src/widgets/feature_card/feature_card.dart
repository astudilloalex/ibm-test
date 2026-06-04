import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/icons/accrue_icons.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:flutter/material.dart';

/// Feature Card - A pure presentational card for displaying features.
///
/// This widget uses slots/callbacks for all data. It has no BLoC dependencies.
///
/// Usage:
/// ```dart
/// FeatureCard(
///   icon: AccrueIcons.featureReports,
///   iconBackgroundColor: AccrueColors.primarySurface,
///   iconColor: AccrueColors.primary,
///   title: 'Reportes Básicos',
///   description: 'Visualiza reportes básicos como ganancias, pérdidas y más.',
///   onTap: () {},
/// )
/// ```
class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.iconBackgroundColor,
    this.iconColor,
    this.onTap,
    this.trailing,
    this.showArrow = true,
    this.padding,
    this.backgroundColor,
    this.borderRadius,
  });

  /// Icon to display.
  final IconData icon;

  /// Title text.
  final String title;

  /// Optional description text.
  final String? description;

  /// Background color for the icon container.
  final Color? iconBackgroundColor;

  /// Color for the icon.
  final Color? iconColor;

  /// Callback when the card is tapped.
  final VoidCallback? onTap;

  /// Optional trailing widget (replaces arrow when provided).
  final Widget? trailing;

  /// Whether to show the arrow icon.
  final bool showArrow;

  /// Custom padding for the card content.
  final EdgeInsetsGeometry? padding;

  /// Background color of the card.
  final Color? backgroundColor;

  /// Border radius of the card.
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: padding ?? const EdgeInsets.all(AccrueSpacing.cardPadding),
      decoration: BoxDecoration(
        color: backgroundColor ?? AccrueColors.cardBackground,
        borderRadius: BorderRadius.circular(
          borderRadius ?? AccrueSpacing.cardRadius,
        ),
        border: Border.all(
          color: AccrueColors.border,
        ),
      ),
      child: Row(
        children: [
          // Icon
          _IconContainer(
            icon: icon,
            backgroundColor: iconBackgroundColor ?? AccrueColors.primarySurface,
            iconColor: iconColor ?? AccrueColors.primary,
          ),

          const SizedBox(width: AccrueSpacing.md),

          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: AccrueTypography.titleSmall.copyWith(
                    fontWeight: AccrueTypography.semiBold,
                  ),
                ),
                if (description != null) ...[
                  const SizedBox(height: AccrueSpacing.xs),
                  Text(
                    description!,
                    style: AccrueTypography.bodySmall.copyWith(
                      color: AccrueColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),

          // Trailing or arrow
          if (trailing != null)
            trailing!
          else if (showArrow)
            const Icon(
              AccrueIcons.chevronRight,
              color: AccrueColors.textTertiary,
              size: 20,
            ),
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(
          borderRadius ?? AccrueSpacing.cardRadius,
        ),
        child: content,
      );
    }

    return content;
  }
}

class _IconContainer extends StatelessWidget {
  const _IconContainer({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusMd),
      ),
      child: Stack(
        children: [
          Center(
            child: Icon(
              icon,
              size: 24,
              color: iconColor,
            ),
          ),
          // Success badge (optional visual indicator)
          Positioned(
            right: 4,
            bottom: 4,
            child: Container(
              width: 14,
              height: 14,
              decoration: const BoxDecoration(
                color: AccrueColors.success,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                AccrueIcons.check,
                size: 10,
                color: AccrueColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A variant of [FeatureCard] without the check badge on the icon.
class FeatureCardSimple extends StatelessWidget {
  const FeatureCardSimple({
    super.key,
    required this.icon,
    required this.title,
    this.description,
    this.iconBackgroundColor,
    this.iconColor,
    this.onTap,
    this.showArrow = true,
    this.padding,
  });

  final IconData icon;
  final String title;
  final String? description;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final VoidCallback? onTap;
  final bool showArrow;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: padding ?? const EdgeInsets.all(AccrueSpacing.cardPadding),
      decoration: BoxDecoration(
        color: AccrueColors.cardBackground,
        borderRadius: BorderRadius.circular(AccrueSpacing.cardRadius),
        border: Border.all(
          color: AccrueColors.border,
        ),
      ),
      child: Row(
        children: [
          // Simple icon container
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: iconBackgroundColor ?? AccrueColors.primarySurface,
              borderRadius: BorderRadius.circular(AccrueSpacing.radiusMd),
            ),
            child: Icon(
              icon,
              size: 24,
              color: iconColor ?? AccrueColors.primary,
            ),
          ),

          const SizedBox(width: AccrueSpacing.md),

          // Text content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: AccrueTypography.titleSmall.copyWith(
                    fontWeight: AccrueTypography.semiBold,
                  ),
                ),
                if (description != null) ...[
                  const SizedBox(height: AccrueSpacing.xs),
                  Text(
                    description!,
                    style: AccrueTypography.bodySmall.copyWith(
                      color: AccrueColors.textSecondary,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),

          if (showArrow)
            const Icon(
              AccrueIcons.chevronRight,
              color: AccrueColors.textTertiary,
              size: 20,
            ),
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AccrueSpacing.cardRadius),
        child: content,
      );
    }

    return content;
  }
}
