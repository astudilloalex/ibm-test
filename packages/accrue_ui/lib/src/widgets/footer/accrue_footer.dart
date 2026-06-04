import 'package:accrue_ui/src/colors/accrue_colors.dart';
import 'package:accrue_ui/src/spacing/accrue_spacing.dart';
import 'package:accrue_ui/src/typography/accrue_typography.dart';
import 'package:flutter/material.dart';

/// A footer link item for the [AccrueFooter].
class AccrueFooterLink {
  const AccrueFooterLink({
    required this.label,
    this.onTap,
  });

  /// The label text for the link.
  final String label;

  /// Callback when the link is tapped.
  final VoidCallback? onTap;
}

/// Accrue Footer - A pure presentational footer component.
///
/// This widget uses slots/callbacks for all data. It has no BLoC dependencies.
///
/// Usage:
/// ```dart
/// AccrueFooter(
///   copyrightText: '© 2024 Accrue',
///   links: [
///     AccrueFooterLink(label: 'Privacidad', onTap: () {}),
///     AccrueFooterLink(label: 'Términos', onTap: () {}),
///   ],
/// )
/// ```
class AccrueFooter extends StatelessWidget {
  const AccrueFooter({
    super.key,
    required this.copyrightText,
    this.links = const [],
    this.backgroundColor,
    this.showTopBorder = true,
    this.padding,
  });

  /// Copyright text displayed on the left side.
  final String copyrightText;

  /// Links displayed in the footer.
  final List<AccrueFooterLink> links;

  /// Background color of the footer.
  final Color? backgroundColor;

  /// Whether to show a top border.
  final bool showTopBorder;

  /// Custom padding for the footer content.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AccrueColors.surface,
        border: showTopBorder
            ? const Border(
                top: BorderSide(
                  color: AccrueColors.border,
                ),
              )
            : null,
      ),
      padding: padding ??
          const EdgeInsets.symmetric(
            horizontal: AccrueSpacing.pageHorizontalPadding,
            vertical: AccrueSpacing.lg,
          ),
      child: Row(
        children: [
          // Copyright text
          Text(
            copyrightText,
            style: AccrueTypography.bodySmall.copyWith(
              color: AccrueColors.textTertiary,
            ),
          ),

          // Links
          if (links.isNotEmpty) ...[
            const SizedBox(width: AccrueSpacing.xxl),
            ...links.map(_buildLink),
          ],

          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildLink(AccrueFooterLink link) {
    return Padding(
      padding: const EdgeInsets.only(right: AccrueSpacing.lg),
      child: InkWell(
        onTap: link.onTap,
        borderRadius: BorderRadius.circular(AccrueSpacing.radiusSm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AccrueSpacing.xs,
            vertical: AccrueSpacing.xxs,
          ),
          child: Text(
            link.label,
            style: AccrueTypography.link.copyWith(
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
