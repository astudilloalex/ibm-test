import 'package:accrue_core/ui/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// A reusable gradient background widget with decorative circle shapes.
///
/// This widget provides a consistent background style across auth and
/// onboarding screens with a gradient and two decorative circles.
class GradientBackground extends StatelessWidget {
  const GradientBackground({required this.child, super.key});

  /// The content to display on top of the gradient background.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final Size size = MediaQuery.sizeOf(context);

    return Stack(
      children: [
        // Gradient background
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        AppColors.primary.withValues(alpha: 0.05),
                        AppColors.darkBackground,
                        AppColors.darkBackground,
                      ]
                    : [
                        AppColors.primary.withValues(alpha: 0.05),
                        AppColors.white,
                        AppColors.white,
                      ],
              ),
            ),
          ),
        ),
        // Bottom-right decorative circle
        Positioned(
          right: 0,
          bottom: 0,
          child: Container(
            width: size.width * 0.5,
            height: size.height * 0.5,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.05),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(9999),
              ),
            ),
          ),
        ),
        // Top-left decorative circle
        Positioned(
          left: -size.width * 0.25,
          top: -size.height * 0.25,
          child: Container(
            width: size.width * 0.5,
            height: size.height * 0.5,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
              borderRadius: const BorderRadius.only(
                bottomRight: Radius.circular(9999),
              ),
            ),
          ),
        ),
        // Main content
        child,
      ],
    );
  }
}
