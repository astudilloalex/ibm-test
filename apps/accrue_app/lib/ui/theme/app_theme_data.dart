import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';

class AppThemeData {
  const AppThemeData._();

  static ThemeData get dark {
    const AppColorExtension colorExtension = AppColorExtension(
      primary: AccrueColors.primaryLight,
      secondary: AccrueColors.secondaryLight,
      tertiary: AccrueColors.secondary,
      error: AccrueColors.errorLight,
      warning: AccrueColors.warningLight,
      info: AccrueColors.infoLight,
      success: AccrueColors.successLight,
      background: AppColors.darkBackground,
      surface: AppColors.darkJungleGreen,
      textPrimary: AccrueColors.white,
      textSecondary: AccrueColors.textTertiary,
      textTertiary: AccrueColors.border,
      textError: AccrueColors.errorLight,
      textWarning: AccrueColors.warningLight,
      textInfo: AccrueColors.infoLight,
      textSuccess: AccrueColors.successLight,
      textBackground: AccrueColors.white,
      textSurface: AccrueColors.white,
      tableHeaderBackground: AccrueColors.ghostWhite,
      disabled: AccrueColors.manatee,
    );
    return ThemeData.dark().copyWith(
      cardTheme: CardThemeData(
        color: AppColors.darkJungleGreen,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      extensions: [colorExtension],
      // filledButtonTheme: FilledButtonThemeData(
      //   style: FilledButton.styleFrom(
      //     backgroundColor: AccrueColors.primary,
      //     shape: RoundedRectangleBorder(
      //       borderRadius: BorderRadius.circular(10.0),
      //     ),
      //     minimumSize: const Size(200.0, 48.0),
      //   ),
      // ),
      inputDecorationTheme: InputDecorationThemeData(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
      ),
      scaffoldBackgroundColor: AppColors.darkBackground,
      visualDensity: VisualDensity.compact,
    );
  }

  static ThemeData get light {
    const AppColorExtension colorExtension = AppColorExtension(
      primary: AccrueColors.primaryLight,
      secondary: AccrueColors.secondaryLight,
      tertiary: AccrueColors.secondaryDark,
      error: AccrueColors.error,
      warning: AccrueColors.warning,
      info: AccrueColors.info,
      success: AccrueColors.success,
      background: AccrueColors.background,
      surface: AccrueColors.surface,
      textPrimary: AccrueColors.textPrimary,
      textSecondary: AccrueColors.textSecondary,
      textTertiary: AccrueColors.textTertiary,
      textError: AccrueColors.error,
      textWarning: AccrueColors.warning,
      textInfo: AccrueColors.info,
      textSuccess: AccrueColors.success,
      textBackground: AccrueColors.textPrimary,
      textSurface: AccrueColors.textPrimary,
      tableHeaderBackground: AccrueColors.ghostWhite,
      disabled: AccrueColors.manatee,
    );
    return ThemeData.light().copyWith(
      cardTheme: CardThemeData(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
      ),
      extensions: [colorExtension],
      inputDecorationTheme: InputDecorationThemeData(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.0)),
      ),
      listTileTheme: ListTileThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
      ),
      switchTheme: const SwitchThemeData(),
      visualDensity: VisualDensity.compact,
    );
  }
}
