import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccrueSpacing', () {
    group('Base Spacing Values', () {
      test('none should be 0', () {
        expect(AccrueSpacing.none, 0);
      });

      test('xxs should be 2', () {
        expect(AccrueSpacing.xxs, 2);
      });

      test('xs should be 4', () {
        expect(AccrueSpacing.xs, 4);
      });

      test('sm should be 8', () {
        expect(AccrueSpacing.sm, 8);
      });

      test('md should be 12', () {
        expect(AccrueSpacing.md, 12);
      });

      test('lg should be 16', () {
        expect(AccrueSpacing.lg, 16);
      });

      test('xl should be 20', () {
        expect(AccrueSpacing.xl, 20);
      });

      test('xxl should be 24', () {
        expect(AccrueSpacing.xxl, 24);
      });

      test('xxxl should be 32', () {
        expect(AccrueSpacing.xxxl, 32);
      });

      test('xxxxl should be 40', () {
        expect(AccrueSpacing.xxxxl, 40);
      });

      test('huge should be 48', () {
        expect(AccrueSpacing.huge, 48);
      });

      test('massive should be 64', () {
        expect(AccrueSpacing.massive, 64);
      });

      test('spacing values should follow 8px grid', () {
        // These values should be multiples of 4 (half of 8) for flexibility
        expect(AccrueSpacing.xs % 4, 0);
        expect(AccrueSpacing.sm % 4, 0);
        expect(AccrueSpacing.lg % 4, 0);
        expect(AccrueSpacing.xxl % 4, 0);
        expect(AccrueSpacing.xxxl % 4, 0);
      });
    });

    group('Component-Specific Spacing', () {
      test('cardPadding should be defined', () {
        expect(AccrueSpacing.cardPadding, 16);
      });

      test('cardContentPadding should be defined', () {
        expect(AccrueSpacing.cardContentPadding, 12);
      });

      test('sectionPadding should be defined', () {
        expect(AccrueSpacing.sectionPadding, 24);
      });

      test('pageHorizontalPadding should be defined', () {
        expect(AccrueSpacing.pageHorizontalPadding, 24);
      });

      test('pageVerticalPadding should be defined', () {
        expect(AccrueSpacing.pageVerticalPadding, 32);
      });

      test('appBarPadding should be defined', () {
        expect(AccrueSpacing.appBarPadding, 24);
      });

      test('cardGap should be defined', () {
        expect(AccrueSpacing.cardGap, 16);
      });

      test('sectionGap should be defined', () {
        expect(AccrueSpacing.sectionGap, 24);
      });

      test('buttonHorizontalPadding should be defined', () {
        expect(AccrueSpacing.buttonHorizontalPadding, 24);
      });

      test('buttonVerticalPadding should be defined', () {
        expect(AccrueSpacing.buttonVerticalPadding, 12);
      });

      test('iconTextGap should be defined', () {
        expect(AccrueSpacing.iconTextGap, 8);
      });

      test('inputPadding should be defined', () {
        expect(AccrueSpacing.inputPadding, 12);
      });
    });

    group('Border Radius', () {
      test('radiusNone should be 0', () {
        expect(AccrueSpacing.radiusNone, 0);
      });

      test('radiusSm should be 4', () {
        expect(AccrueSpacing.radiusSm, 4);
      });

      test('radiusMd should be 8', () {
        expect(AccrueSpacing.radiusMd, 8);
      });

      test('radiusLg should be 12', () {
        expect(AccrueSpacing.radiusLg, 12);
      });

      test('radiusXl should be 16', () {
        expect(AccrueSpacing.radiusXl, 16);
      });

      test('radiusFull should be very large for pill shapes', () {
        expect(AccrueSpacing.radiusFull, 999);
      });

      test('cardRadius should be defined', () {
        expect(AccrueSpacing.cardRadius, 12);
      });

      test('buttonRadius should be defined', () {
        expect(AccrueSpacing.buttonRadius, 8);
      });

      test('badgeRadius should be defined', () {
        expect(AccrueSpacing.badgeRadius, 6);
      });

      test('inputRadius should be defined', () {
        expect(AccrueSpacing.inputRadius, 8);
      });
    });

    group('Elevation', () {
      test('elevationNone should be 0', () {
        expect(AccrueSpacing.elevationNone, 0);
      });

      test('elevationSm should be 2', () {
        expect(AccrueSpacing.elevationSm, 2);
      });

      test('elevationMd should be 4', () {
        expect(AccrueSpacing.elevationMd, 4);
      });

      test('elevationLg should be 8', () {
        expect(AccrueSpacing.elevationLg, 8);
      });

      test('elevationXl should be 16', () {
        expect(AccrueSpacing.elevationXl, 16);
      });

      test('elevation values should increase progressively', () {
        expect(AccrueSpacing.elevationSm, lessThan(AccrueSpacing.elevationMd));
        expect(AccrueSpacing.elevationMd, lessThan(AccrueSpacing.elevationLg));
        expect(AccrueSpacing.elevationLg, lessThan(AccrueSpacing.elevationXl));
      });
    });
  });
}
