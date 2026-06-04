import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:flutter/material.dart';

/// Metrics Card - A pure presentational card for displaying financial metrics.
///
/// This widget uses slots/callbacks for all data. It has no BLoC dependencies.
///
/// Usage:
/// ```dart
/// MetricsCard(
///   icon: AccrueIcons.sales,
///   iconColor: AccrueColors.iconSales,
///   label: 'Ventas',
///   value: '\$0.00',
///   subtitle: 'este mes',
///   footer: 'Transacciones límites: 0/500',
/// )
/// ```
class MetricsCard extends StatelessWidget {
  const MetricsCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
    this.iconBackgroundColor,
    this.subtitle,
    this.footer,
    this.footerWidget,
    this.onTap,
    this.padding,
    this.minWidth,
  });

  /// Icon to display.
  final IconData icon;

  /// Label text (e.g., "Ventas", "Gastos").
  final String label;

  /// Main value text (e.g., "\$0.00").
  final String value;

  /// Color for the icon.
  final Color? iconColor;

  /// Background color for the icon container.
  final Color? iconBackgroundColor;

  /// Optional subtitle below the value (e.g., "este mes").
  final String? subtitle;

  /// Optional footer text (e.g., "Transacciones: 0/500").
  final String? footer;

  /// Optional custom footer widget (overrides footer text).
  final Widget? footerWidget;

  /// Callback when the card is tapped.
  final VoidCallback? onTap;

  /// Custom padding for the card content.
  final EdgeInsetsGeometry? padding;

  /// Minimum width of the card.
  final double? minWidth;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      constraints: BoxConstraints(
        minWidth: minWidth ?? 150,
      ),
      padding: padding ?? const EdgeInsets.all(AccrueSpacing.cardPadding),
      decoration: BoxDecoration(
        color: AccrueColors.cardBackground,
        borderRadius: BorderRadius.circular(AccrueSpacing.cardRadius),
        border: Border.all(
          color: AccrueColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with icon and label
          Row(
            children: [
              _IconBadge(
                icon: icon,
                color: iconColor ?? AccrueColors.primary,
                backgroundColor: iconBackgroundColor,
              ),
              const SizedBox(width: AccrueSpacing.sm),
              Text(
                label,
                style: AccrueTypography.labelMedium.copyWith(
                  color: AccrueColors.textSecondary,
                ),
              ),
            ],
          ),

          const SizedBox(height: AccrueSpacing.md),

          // Value
          Text(
            value,
            style: AccrueTypography.moneyMedium.copyWith(
              color: AccrueColors.textPrimary,
            ),
          ),

          // Subtitle
          if (subtitle != null) ...[
            const SizedBox(height: AccrueSpacing.xxs),
            Text(
              subtitle!,
              style: AccrueTypography.caption.copyWith(
                color: AccrueColors.textTertiary,
              ),
            ),
          ],

          // Footer
          if (footerWidget != null || footer != null) ...[
            const SizedBox(height: AccrueSpacing.sm),
            const Divider(height: 1, color: AccrueColors.divider),
            const SizedBox(height: AccrueSpacing.sm),
            if (footerWidget != null)
              footerWidget!
            else
              Text(
                footer!,
                style: AccrueTypography.caption.copyWith(
                  color: AccrueColors.textTertiary,
                ),
              ),
          ],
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

class _IconBadge extends StatelessWidget {
  const _IconBadge({
    required this.icon,
    required this.color,
    this.backgroundColor,
  });

  final IconData icon;
  final Color color;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: backgroundColor ?? color.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        size: 14,
        color: color,
      ),
    );
  }
}

/// A horizontal row of [MetricsCard] widgets.
///
/// Usage:
/// ```dart
/// MetricsCardRow(
///   metrics: [
///     MetricsCardData(icon: AccrueIcons.sales, label: 'Ventas', value: '\$0.00'),
///     MetricsCardData(icon: AccrueIcons.expenses, label: 'Gastos', value: '\$0.00'),
///   ],
/// )
/// ```
class MetricsCardRow extends StatelessWidget {
  const MetricsCardRow({
    super.key,
    required this.metrics,
    this.spacing = AccrueSpacing.cardGap,
  });

  /// List of metrics to display.
  final List<MetricsCardData> metrics;

  /// Spacing between cards.
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (int i = 0; i < metrics.length; i++) ...[
          Expanded(
            child: MetricsCard(
              icon: metrics[i].icon,
              label: metrics[i].label,
              value: metrics[i].value,
              iconColor: metrics[i].iconColor,
              subtitle: metrics[i].subtitle,
              footer: metrics[i].footer,
              onTap: metrics[i].onTap,
            ),
          ),
          if (i < metrics.length - 1) SizedBox(width: spacing),
        ],
      ],
    );
  }
}

/// Data class for [MetricsCardRow].
class MetricsCardData {
  const MetricsCardData({
    required this.icon,
    required this.label,
    required this.value,
    this.iconColor,
    this.subtitle,
    this.footer,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? iconColor;
  final String? subtitle;
  final String? footer;
  final VoidCallback? onTap;
}
