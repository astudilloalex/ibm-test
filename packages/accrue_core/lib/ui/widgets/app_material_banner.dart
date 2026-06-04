import 'dart:async';

import 'package:accrue_core/ui/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Controller to manage MaterialBanner lifecycle with auto-dismiss functionality.
///
/// This singleton controller handles the timer for auto-dismissing banners
/// and ensures proper cleanup when the user manually dismisses the banner.
class MaterialBannerController {
  MaterialBannerController._();

  static final MaterialBannerController _instance =
      MaterialBannerController._();

  /// Returns the singleton instance of [MaterialBannerController].
  static MaterialBannerController get instance => _instance;

  Timer? _autoDismissTimer;

  /// Starts or restarts the auto-dismiss timer.
  ///
  /// If a timer is already running, it will be cancelled before starting
  /// the new one.
  void _startAutoDismissTimer(BuildContext context, Duration duration) {
    _cancelAutoDismissTimer();
    _autoDismissTimer = Timer(duration, () {
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
      }
    });
  }

  /// Cancels the running auto-dismiss timer if one exists.
  void _cancelAutoDismissTimer() {
    _autoDismissTimer?.cancel();
    _autoDismissTimer = null;
  }

  /// Hides the current MaterialBanner and cancels any running auto-dismiss timer.
  void hide(BuildContext context) {
    _cancelAutoDismissTimer();
    ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
  }
}

/// Show a MaterialBanner in the ScaffoldMessenger.
///
/// The banner will automatically dismiss after [autoDismissDuration] (default: 5 seconds).
/// If the user manually dismisses the banner, the timer is cancelled.
///
/// Parameters:
/// - [context]: BuildContext required
/// - [message]: Message to show
/// - [onReload]: Optional callback for the reload button. If null, the button is not shown
/// - [onDismiss]: Optional callback when closed. If null, only hides the banner
/// - [autoDismissDuration]: Duration before auto-dismiss (default: 5 seconds)
void showAppMaterialBanner(
  BuildContext context, {
  required String message,
  VoidCallback? onReload,
  VoidCallback? onDismiss,
  Duration autoDismissDuration = const Duration(seconds: 5),
}) {
  final bool isDark = Theme.of(context).brightness == Brightness.dark;
  final MaterialBannerController controller = MaterialBannerController.instance;

  // Cancel any existing timer and hide current banner
  controller.hide(context);

  ScaffoldMessenger.of(context).showMaterialBanner(
    MaterialBanner(
      content: SelectableText(
        message,
        style: TextStyle(
          color: isDark ? AppColors.white : AppColors.darkJungleGreen,
        ),
      ),
      backgroundColor: isDark
          ? AppColors.darkBackground.withValues(alpha: 0.95)
          : AppColors.white.withValues(alpha: 0.95),
      leading: const Icon(Icons.error_outline, color: AppColors.error),
      actions: <Widget>[
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (onReload != null)
              IconButton(
                onPressed: () {
                  controller.hide(context);
                  onReload();
                },
                icon: const Icon(Icons.refresh),
              ),
            IconButton(
              onPressed: () {
                controller.hide(context);
                onDismiss?.call();
              },
              icon: const Icon(Icons.close),
            ),
          ],
        ),
      ],
    ),
  );

  // Start auto-dismiss timer after showing the banner
  controller._startAutoDismissTimer(context, autoDismissDuration);
}

/// Hides the current MaterialBanner if exists and cancels any auto-dismiss timer.
void hideAppMaterialBanner(BuildContext context) {
  MaterialBannerController.instance.hide(context);
}
