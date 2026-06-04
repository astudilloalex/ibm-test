import 'package:accrue_ui/src/widgets/responsive/responsive_extensions.dart';
import 'package:flutter/material.dart';

typedef ResponsiveWidgetBuilder = Widget Function(BuildContext context);

class AccrueResponsiveBuilder extends StatelessWidget {
  final ResponsiveWidgetBuilder mobile; // The only required builder
  final ResponsiveWidgetBuilder? tablet;
  final ResponsiveWidgetBuilder? desktop;
  final ResponsiveWidgetBuilder? watch;

  const AccrueResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.watch,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 1. Validate Desktop
        if (constraints.isDesktop) {
          // If there is a desktop view, use it.
          // If not, fall back to tablet. If there is no tablet, fall back to mobile.
          return desktop?.call(context) ??
              tablet?.call(context) ??
              mobile(context);
        }

        // 2. Validate Tablet
        if (constraints.isTablet) {
          return tablet?.call(context) ?? mobile(context);
        }

        // 3. Validate Watch
        if (constraints.isWatch) {
          return watch?.call(context) ?? mobile(context);
        }

        // 4. By default, always return Mobile
        return mobile(context);
      },
    );
  }
}
