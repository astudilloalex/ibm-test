import 'package:accrue_ui/src/widgets/responsive/accrue_breakpoints.dart';
import 'package:flutter/material.dart';

extension ResponsiveConstraints on BoxConstraints {
  bool get isWatch => maxWidth <= AccrueBreakpoints.watchMax;
  bool get isMobile =>
      maxWidth > AccrueBreakpoints.watchMax &&
      maxWidth <= AccrueBreakpoints.mobileMax;
  bool get isTablet =>
      maxWidth > AccrueBreakpoints.mobileMax &&
      maxWidth <= AccrueBreakpoints.tabletMax;
  bool get isDesktop => maxWidth >= AccrueBreakpoints.desktopMin;
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isWatchScreen => screenWidth <= AccrueBreakpoints.watchMax;

  bool get isMobileScreen =>
      screenWidth > AccrueBreakpoints.watchMax &&
      screenWidth <= AccrueBreakpoints.mobileMax;

  bool get isTabletScreen =>
      screenWidth > AccrueBreakpoints.mobileMax &&
      screenWidth <= AccrueBreakpoints.tabletMax;

  bool get isDesktopScreen => screenWidth >= AccrueBreakpoints.desktopMin;
}

extension AccruePaddingHelper on BuildContext {
  /// Calculates dynamically the horizontal padding to center the content
  /// and limit its maximum width without enclosing the scroll area.
  EdgeInsets get pageHorizontalPadding {
    final screenWidth = MediaQuery.sizeOf(this).width;

    // If the screen is very wide, calculate the extra space and divide it by 2
    if (screenWidth > AccrueBreakpoints.maxContentWidth) {
      final extraSpace = screenWidth - AccrueBreakpoints.maxContentWidth;
      return EdgeInsets.symmetric(horizontal: extraSpace / 2);
    }

    // If the screen is normal (mobile, tablet, small laptop),
    // return a base margin to prevent it from touching the edges.
    return const EdgeInsets.symmetric(
      horizontal: AccrueBreakpoints.defaultPadding,
    );
  }
}
