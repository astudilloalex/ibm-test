import 'package:accrue_core/ui/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

/// Enum representing the different types of snackbar notifications.
enum AppSnackBarType {
  /// Success notification with green styling.
  success,

  /// Error notification with red styling.
  error,

  /// Info notification with blue styling.
  info,

  /// Warning notification with orange/amber styling.
  warning,
}

/// A utility class to show top snackbar notifications.
///
/// This class provides a clean API to display different types of snackbar
/// notifications at the top of the screen using the top_snackbar_flutter package.
///
/// Example usage:
/// ```dart
/// AppTopSnackBar.show(
///   context,
///   message: 'Operation successful!',
///   type: AppSnackBarType.success,
/// );
///
/// // Or use convenience methods:
/// AppTopSnackBar.success(context, message: 'Saved successfully!');
/// AppTopSnackBar.error(context, message: 'Something went wrong');
/// ```
class AppTopSnackBar {
  AppTopSnackBar._();

  /// Default display duration for snackbars.
  static const Duration defaultDisplayDuration = Duration(seconds: 3);

  /// Shows a top snackbar with the specified [type] and [message].
  ///
  /// Parameters:
  /// - [context]: BuildContext required to access the overlay
  /// - [message]: The message to display
  /// - [type]: The type of snackbar (success, error, info, warning)
  /// - [displayDuration]: How long the snackbar should be visible (default: 3 seconds)
  /// - [onTap]: Optional callback when the snackbar is tapped
  /// - [onDismissed]: Optional callback when the snackbar is dismissed
  static void show(
    BuildContext context, {
    required String message,
    AppSnackBarType type = AppSnackBarType.info,
    Duration displayDuration = defaultDisplayDuration,
    VoidCallback? onTap,
    VoidCallback? onDismissed,
  }) {
    final Widget snackBar = _buildSnackBar(
      context,
      message: message,
      type: type,
    );

    showTopSnackBar(
      Overlay.of(context),
      snackBar,
      displayDuration: displayDuration,
      onTap: onTap,
      dismissDirection: [DismissDirection.up],
      onDismissed: onDismissed,
    );
  }

  /// Shows a success snackbar.
  ///
  /// Convenience method equivalent to calling [show] with [AppSnackBarType.success].
  static void success(
    BuildContext context, {
    required String message,
    Duration displayDuration = defaultDisplayDuration,
    VoidCallback? onTap,
    VoidCallback? onDismissed,
  }) {
    show(
      context,
      message: message,
      type: AppSnackBarType.success,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: onDismissed,
    );
  }

  /// Shows an error snackbar.
  ///
  /// Convenience method equivalent to calling [show] with [AppSnackBarType.error].
  static void error(
    BuildContext context, {
    required String message,
    Duration displayDuration = defaultDisplayDuration,
    VoidCallback? onTap,
    VoidCallback? onDismissed,
  }) {
    show(
      context,
      message: message,
      type: AppSnackBarType.error,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: onDismissed,
    );
  }

  /// Shows an info snackbar.
  ///
  /// Convenience method equivalent to calling [show] with [AppSnackBarType.info].
  static void info(
    BuildContext context, {
    required String message,
    Duration displayDuration = defaultDisplayDuration,
    VoidCallback? onTap,
    VoidCallback? onDismissed,
  }) {
    show(
      context,
      message: message,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: onDismissed,
    );
  }

  /// Shows a warning snackbar.
  ///
  /// Convenience method equivalent to calling [show] with [AppSnackBarType.warning].
  static void warning(
    BuildContext context, {
    required String message,
    Duration displayDuration = defaultDisplayDuration,
    VoidCallback? onTap,
    VoidCallback? onDismissed,
  }) {
    show(
      context,
      message: message,
      type: AppSnackBarType.warning,
      displayDuration: displayDuration,
      onTap: onTap,
      onDismissed: onDismissed,
    );
  }

  /// Builds the appropriate CustomSnackBar widget based on the type.
  static Widget _buildSnackBar(
    BuildContext context, {
    required String message,
    required AppSnackBarType type,
  }) {
    switch (type) {
      case AppSnackBarType.success:
        return CustomSnackBar.success(
          message: message,
          backgroundColor: AppColors.success,
        );
      case AppSnackBarType.error:
        return CustomSnackBar.error(
          message: message,
          backgroundColor: AppColors.error,
        );
      case AppSnackBarType.info:
        return CustomSnackBar.info(
          message: message,
          backgroundColor: AppColors.info,
        );
      case AppSnackBarType.warning:
        return CustomSnackBar.info(
          message: message,
          backgroundColor: AppColors.warning,
        );
    }
  }
}
