import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/icons/accrue_icons.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:flutter/material.dart';

/// Predefined plan types with associated colors.
enum PlanType {
  /// Basic plan - Blue
  basic(AccrueColors.planBasic),

  /// Professional plan - Purple
  professional(AccrueColors.planProfessional),

  /// Enterprise plan - Red
  enterprise(AccrueColors.planEnterprise),

  /// Premium plan - Green
  premium(AccrueColors.planPremium);

  const PlanType(this.color);

  /// The color associated with this plan type.
  final Color color;
}

/// Plan Badge - A pure presentational badge for subscription plans.
///
/// This widget uses slots/callbacks for all data. It has no BLoC dependencies.
///
/// Usage:
/// ```dart
/// // Using predefined plan type
/// PlanBadge(
///   planName: 'Básico',
///   planType: PlanType.basic,
///   onTap: () {},
/// )
///
/// // Using custom color
/// PlanBadge(
///   planName: 'Premium',
///   backgroundColor: Colors.purple,
///   onTap: () {},
/// )
/// ```
class PlanBadge extends StatelessWidget {
  const PlanBadge({
    super.key,
    required this.planName,
    this.planType,
    this.backgroundColor,
    this.textColor,
    this.onTap,
    this.showDropdownIcon = true,
    this.size = PlanBadgeSize.medium,
  });

  /// The name of the plan to display.
  final String planName;

  /// Predefined plan type (determines color automatically).
  final PlanType? planType;

  /// Custom background color (overrides planType color).
  final Color? backgroundColor;

  /// Custom text color.
  final Color? textColor;

  /// Callback when the badge is tapped.
  final VoidCallback? onTap;

  /// Whether to show a dropdown icon.
  final bool showDropdownIcon;

  /// Size variant of the badge.
  final PlanBadgeSize size;

  Color get _backgroundColor {
    if (backgroundColor != null) return backgroundColor!;
    if (planType != null) return planType!.color;
    return AccrueColors.primary;
  }

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: EdgeInsets.symmetric(
        horizontal: size.horizontalPadding,
        vertical: size.verticalPadding,
      ),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(AccrueSpacing.badgeRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            planName,
            style: size.textStyle.copyWith(
              color: textColor ?? AccrueColors.textOnPrimary,
            ),
          ),
          if (showDropdownIcon) ...[
            SizedBox(width: size.iconGap),
            Icon(
              AccrueIcons.chevronDown,
              size: size.iconSize,
              color: textColor ?? AccrueColors.textOnPrimary,
            ),
          ],
        ],
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AccrueSpacing.badgeRadius),
        child: content,
      );
    }

    return content;
  }
}

/// Size variants for [PlanBadge].
enum PlanBadgeSize {
  /// Small size - compact badge
  small(
    horizontalPadding: 8,
    verticalPadding: 4,
    iconSize: 14,
    iconGap: 2,
    textStyle: AccrueTypography.labelSmall,
  ),

  /// Medium size - default badge
  medium(
    horizontalPadding: 12,
    verticalPadding: 6,
    iconSize: 16,
    iconGap: 4,
    textStyle: AccrueTypography.labelMedium,
  ),

  /// Large size - prominent badge
  large(
    horizontalPadding: 16,
    verticalPadding: 8,
    iconSize: 18,
    iconGap: 6,
    textStyle: AccrueTypography.labelLarge,
  );

  const PlanBadgeSize({
    required this.horizontalPadding,
    required this.verticalPadding,
    required this.iconSize,
    required this.iconGap,
    required this.textStyle,
  });

  final double horizontalPadding;
  final double verticalPadding;
  final double iconSize;
  final double iconGap;
  final TextStyle textStyle;
}
