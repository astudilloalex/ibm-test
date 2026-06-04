import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccrueTypography', () {
    group('Font Family', () {
      test('fontFamily should be Inter', () {
        expect(AccrueTypography.fontFamily, 'Inter');
      });

      test('fontFamilyFallback should include common fonts', () {
        expect(AccrueTypography.fontFamilyFallback, contains('Roboto'));
        expect(AccrueTypography.fontFamilyFallback, contains('sans-serif'));
      });
    });

    group('Font Weights', () {
      test('regular should be 400', () {
        expect(AccrueTypography.regular, FontWeight.w400);
      });

      test('medium should be 500', () {
        expect(AccrueTypography.medium, FontWeight.w500);
      });

      test('semiBold should be 600', () {
        expect(AccrueTypography.semiBold, FontWeight.w600);
      });

      test('bold should be 700', () {
        expect(AccrueTypography.bold, FontWeight.w700);
      });
    });

    group('Display Styles', () {
      test('displayLarge should have correct properties', () {
        expect(AccrueTypography.displayLarge.fontSize, 57);
        expect(AccrueTypography.displayLarge.fontWeight, AccrueTypography.bold);
        expect(AccrueTypography.displayLarge.fontFamily,
            AccrueTypography.fontFamily);
      });

      test('displayMedium should have correct properties', () {
        expect(AccrueTypography.displayMedium.fontSize, 45);
        expect(
            AccrueTypography.displayMedium.fontWeight, AccrueTypography.bold);
      });

      test('displaySmall should have correct properties', () {
        expect(AccrueTypography.displaySmall.fontSize, 36);
        expect(AccrueTypography.displaySmall.fontWeight, AccrueTypography.bold);
      });

      test('display sizes should decrease progressively', () {
        expect(
          AccrueTypography.displayLarge.fontSize,
          greaterThan(AccrueTypography.displayMedium.fontSize!),
        );
        expect(
          AccrueTypography.displayMedium.fontSize,
          greaterThan(AccrueTypography.displaySmall.fontSize!),
        );
      });
    });

    group('Headline Styles', () {
      test('headlineLarge should have correct properties', () {
        expect(AccrueTypography.headlineLarge.fontSize, 32);
        expect(AccrueTypography.headlineLarge.fontWeight,
            AccrueTypography.semiBold);
      });

      test('headlineMedium should have correct properties', () {
        expect(AccrueTypography.headlineMedium.fontSize, 28);
        expect(AccrueTypography.headlineMedium.fontWeight,
            AccrueTypography.semiBold);
      });

      test('headlineSmall should have correct properties', () {
        expect(AccrueTypography.headlineSmall.fontSize, 24);
        expect(AccrueTypography.headlineSmall.fontWeight,
            AccrueTypography.semiBold);
      });

      test('headline sizes should decrease progressively', () {
        expect(
          AccrueTypography.headlineLarge.fontSize,
          greaterThan(AccrueTypography.headlineMedium.fontSize!),
        );
        expect(
          AccrueTypography.headlineMedium.fontSize,
          greaterThan(AccrueTypography.headlineSmall.fontSize!),
        );
      });
    });

    group('Title Styles', () {
      test('titleLarge should have correct properties', () {
        expect(AccrueTypography.titleLarge.fontSize, 22);
        expect(
            AccrueTypography.titleLarge.fontWeight, AccrueTypography.semiBold);
      });

      test('titleMedium should have correct properties', () {
        expect(AccrueTypography.titleMedium.fontSize, 16);
        expect(
            AccrueTypography.titleMedium.fontWeight, AccrueTypography.medium);
      });

      test('titleSmall should have correct properties', () {
        expect(AccrueTypography.titleSmall.fontSize, 14);
        expect(AccrueTypography.titleSmall.fontWeight, AccrueTypography.medium);
      });
    });

    group('Body Styles', () {
      test('bodyLarge should have correct properties', () {
        expect(AccrueTypography.bodyLarge.fontSize, 16);
        expect(AccrueTypography.bodyLarge.fontWeight, AccrueTypography.regular);
      });

      test('bodyMedium should have correct properties', () {
        expect(AccrueTypography.bodyMedium.fontSize, 14);
        expect(
            AccrueTypography.bodyMedium.fontWeight, AccrueTypography.regular);
      });

      test('bodySmall should have correct properties', () {
        expect(AccrueTypography.bodySmall.fontSize, 12);
        expect(AccrueTypography.bodySmall.fontWeight, AccrueTypography.regular);
      });
    });

    group('Label Styles', () {
      test('labelLarge should have correct properties', () {
        expect(AccrueTypography.labelLarge.fontSize, 14);
        expect(AccrueTypography.labelLarge.fontWeight, AccrueTypography.medium);
      });

      test('labelMedium should have correct properties', () {
        expect(AccrueTypography.labelMedium.fontSize, 12);
        expect(
            AccrueTypography.labelMedium.fontWeight, AccrueTypography.medium);
      });

      test('labelSmall should have correct properties', () {
        expect(AccrueTypography.labelSmall.fontSize, 11);
        expect(AccrueTypography.labelSmall.fontWeight, AccrueTypography.medium);
      });
    });

    group('Special Styles', () {
      test('button should have correct properties', () {
        expect(AccrueTypography.button.fontSize, 14);
        expect(AccrueTypography.button.fontWeight, AccrueTypography.semiBold);
        expect(AccrueTypography.button.color, AccrueColors.textOnPrimary);
      });

      test('caption should have correct properties', () {
        expect(AccrueTypography.caption.fontSize, 12);
        expect(AccrueTypography.caption.fontWeight, AccrueTypography.regular);
        expect(AccrueTypography.caption.color, AccrueColors.textTertiary);
      });

      test('overline should have correct properties', () {
        expect(AccrueTypography.overline.fontSize, 10);
        expect(AccrueTypography.overline.fontWeight, AccrueTypography.medium);
      });

      test('moneyLarge should have correct properties', () {
        expect(AccrueTypography.moneyLarge.fontSize, 24);
        expect(AccrueTypography.moneyLarge.fontWeight, AccrueTypography.bold);
      });

      test('moneyMedium should have correct properties', () {
        expect(AccrueTypography.moneyMedium.fontSize, 18);
        expect(
            AccrueTypography.moneyMedium.fontWeight, AccrueTypography.semiBold);
      });

      test('link should have correct properties', () {
        expect(AccrueTypography.link.fontSize, 14);
        expect(AccrueTypography.link.fontWeight, AccrueTypography.medium);
        expect(AccrueTypography.link.color, AccrueColors.primary);
      });
    });

    group('Text Colors', () {
      test('primary text styles should use textPrimary color', () {
        expect(AccrueTypography.displayLarge.color, AccrueColors.textPrimary);
        expect(AccrueTypography.headlineLarge.color, AccrueColors.textPrimary);
        expect(AccrueTypography.titleLarge.color, AccrueColors.textPrimary);
        expect(AccrueTypography.bodyLarge.color, AccrueColors.textPrimary);
      });

      test('secondary text styles should use textSecondary color', () {
        expect(AccrueTypography.bodySmall.color, AccrueColors.textSecondary);
      });
    });

    group('Line Heights', () {
      test('all styles should have line height defined', () {
        expect(AccrueTypography.displayLarge.height, isNotNull);
        expect(AccrueTypography.headlineLarge.height, isNotNull);
        expect(AccrueTypography.titleLarge.height, isNotNull);
        expect(AccrueTypography.bodyLarge.height, isNotNull);
        expect(AccrueTypography.labelLarge.height, isNotNull);
      });

      test('line heights should be reasonable', () {
        // Line heights should typically be between 1.0 and 2.0
        expect(AccrueTypography.displayLarge.height, greaterThanOrEqualTo(1.0));
        expect(AccrueTypography.displayLarge.height, lessThanOrEqualTo(2.0));
        expect(AccrueTypography.bodyLarge.height, greaterThanOrEqualTo(1.0));
        expect(AccrueTypography.bodyLarge.height, lessThanOrEqualTo(2.0));
      });
    });
  });
}
