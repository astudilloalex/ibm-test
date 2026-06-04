import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccrueColors', () {
    group('Primary Colors', () {
      test('primary should be blue', () {
        expect(AccrueColors.primary, const Color(0xFF2563EB));
      });

      test('primaryLight should be lighter than primary', () {
        expect(
          AccrueColors.primaryLight.computeLuminance(),
          greaterThan(AccrueColors.primary.computeLuminance()),
        );
      });

      test('primaryDark should be darker than primary', () {
        expect(
          AccrueColors.primaryDark.computeLuminance(),
          lessThan(AccrueColors.primary.computeLuminance()),
        );
      });

      test('primarySurface should be very light', () {
        expect(
          AccrueColors.primarySurface.computeLuminance(),
          greaterThan(0.8),
        );
      });
    });

    group('Secondary Colors', () {
      test('secondary should be teal/cyan', () {
        expect(AccrueColors.secondary, const Color(0xFF0891B2));
      });
    });

    group('Semantic Colors', () {
      test('success should be green', () {
        expect(AccrueColors.success, const Color(0xFF10B981));
      });

      test('warning should be amber', () {
        expect(AccrueColors.warning, const Color(0xFFF59E0B));
      });

      test('error should be red', () {
        expect(AccrueColors.error, const Color(0xFFEF4444));
      });

      test('info should be blue', () {
        expect(AccrueColors.info, const Color(0xFF3B82F6));
      });

      test('semantic light colors should be lighter than base', () {
        expect(
          AccrueColors.successLight.computeLuminance(),
          greaterThan(AccrueColors.success.computeLuminance()),
        );
        expect(
          AccrueColors.warningLight.computeLuminance(),
          greaterThan(AccrueColors.warning.computeLuminance()),
        );
        expect(
          AccrueColors.errorLight.computeLuminance(),
          greaterThan(AccrueColors.error.computeLuminance()),
        );
      });
    });

    group('Neutral Colors', () {
      test('white should be pure white', () {
        expect(AccrueColors.white, const Color(0xFFFFFFFF));
      });

      test('background should be light gray', () {
        expect(AccrueColors.background, const Color(0xFFF8FAFC));
      });

      test('surface should be white', () {
        expect(AccrueColors.surface, const Color(0xFFFFFFFF));
      });
    });

    group('Text Colors', () {
      test('textPrimary should be dark', () {
        expect(
          AccrueColors.textPrimary.computeLuminance(),
          lessThan(0.2),
        );
      });

      test('textSecondary should be medium gray', () {
        final luminance = AccrueColors.textSecondary.computeLuminance();
        expect(luminance, greaterThan(0.1));
        expect(luminance, lessThan(0.5));
      });

      test('textTertiary should be lighter than textSecondary', () {
        expect(
          AccrueColors.textTertiary.computeLuminance(),
          greaterThan(AccrueColors.textSecondary.computeLuminance()),
        );
      });

      test('textOnPrimary should be white', () {
        expect(AccrueColors.textOnPrimary, const Color(0xFFFFFFFF));
      });
    });

    group('Plan Badge Colors', () {
      test('all plan colors should be defined', () {
        expect(AccrueColors.planBasic, isNotNull);
        expect(AccrueColors.planProfessional, isNotNull);
        expect(AccrueColors.planEnterprise, isNotNull);
      });

      test('plan colors should be distinct', () {
        expect(AccrueColors.planBasic, isNot(AccrueColors.planProfessional));
        expect(
            AccrueColors.planProfessional, isNot(AccrueColors.planEnterprise));
        expect(AccrueColors.planEnterprise, isNot(AccrueColors.planBasic));
      });
    });

    group('Icon Colors', () {
      test('all icon colors should be defined', () {
        expect(AccrueColors.iconSales, isNotNull);
        expect(AccrueColors.iconExpenses, isNotNull);
        expect(AccrueColors.iconInvoices, isNotNull);
        expect(AccrueColors.iconBalance, isNotNull);
      });
    });

    group('Shadow Colors', () {
      test('shadowLight should have low opacity', () {
        final alpha = (AccrueColors.shadowLight.a * 255.0).round();
        expect(alpha, lessThan(50));
      });

      test('shadowMedium should have higher opacity than shadowLight', () {
        final shadowLightAlpha = (AccrueColors.shadowLight.a * 255.0).round();
        final shadowMediumAlpha = (AccrueColors.shadowMedium.a * 255.0).round();
        expect(shadowMediumAlpha, greaterThan(shadowLightAlpha));
      });
    });
  });
}
