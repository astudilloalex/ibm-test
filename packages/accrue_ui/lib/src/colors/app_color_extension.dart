import 'package:flutter/material.dart';

class AppColorExtension extends ThemeExtension<AppColorExtension> {
  const AppColorExtension({
    required this.primary,
    required this.secondary,
    required this.tertiary,
    required this.error,
    required this.warning,
    required this.info,
    required this.success,
    required this.background,
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.textError,
    required this.textWarning,
    required this.textInfo,
    required this.textSuccess,
    required this.textBackground,
    required this.textSurface,
    required this.tableHeaderBackground,
    required this.disabled,
  });

  final Color primary;
  final Color secondary;
  final Color tertiary;
  final Color error;
  final Color warning;
  final Color info;
  final Color success;
  final Color background;
  final Color surface;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color textError;
  final Color textWarning;
  final Color textInfo;
  final Color textSuccess;
  final Color textBackground;
  final Color textSurface;
  final Color tableHeaderBackground;
  final Color disabled;

  @override
  AppColorExtension copyWith({
    Color? primary,
    Color? secondary,
    Color? tertiary,
    Color? error,
    Color? warning,
    Color? info,
    Color? success,
    Color? background,
    Color? surface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textTertiary,
    Color? textError,
    Color? textWarning,
    Color? textInfo,
    Color? textSuccess,
    Color? textBackground,
    Color? textSurface,
    Color? tableHeaderBackground,
    Color? disabled,
  }) {
    return AppColorExtension(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      tertiary: tertiary ?? this.tertiary,
      error: error ?? this.error,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      success: success ?? this.success,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      textError: textError ?? this.textError,
      textWarning: textWarning ?? this.textWarning,
      textInfo: textInfo ?? this.textInfo,
      textSuccess: textSuccess ?? this.textSuccess,
      textBackground: textBackground ?? this.textBackground,
      textSurface: textSurface ?? this.textSurface,
      tableHeaderBackground:
          tableHeaderBackground ?? this.tableHeaderBackground,
      disabled: disabled ?? this.disabled,
    );
  }

  @override
  AppColorExtension lerp(ThemeExtension<AppColorExtension>? other, double t) {
    if (other is! AppColorExtension) {
      return this;
    }
    return AppColorExtension(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      secondary: Color.lerp(secondary, other.secondary, t) ?? secondary,
      tertiary: Color.lerp(tertiary, other.tertiary, t) ?? tertiary,
      error: Color.lerp(error, other.error, t) ?? error,
      warning: Color.lerp(warning, other.warning, t) ?? warning,
      info: Color.lerp(info, other.info, t) ?? info,
      success: Color.lerp(success, other.success, t) ?? success,
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      textTertiary:
          Color.lerp(textTertiary, other.textTertiary, t) ?? textTertiary,
      textError: Color.lerp(textError, other.textError, t) ?? textError,
      textWarning: Color.lerp(textWarning, other.textWarning, t) ?? textWarning,
      textInfo: Color.lerp(textInfo, other.textInfo, t) ?? textInfo,
      textSuccess: Color.lerp(textSuccess, other.textSuccess, t) ?? textSuccess,
      textBackground:
          Color.lerp(textBackground, other.textBackground, t) ?? textBackground,
      textSurface: Color.lerp(textSurface, other.textSurface, t) ?? textSurface,
      tableHeaderBackground:
          Color.lerp(tableHeaderBackground, other.tableHeaderBackground, t) ??
              tableHeaderBackground,
      disabled: Color.lerp(disabled, other.disabled, t) ?? disabled,
    );
  }
}
