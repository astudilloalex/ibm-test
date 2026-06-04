import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PlanBadge', () {
    Widget buildTestWidget({
      required String planName,
      PlanType? planType,
      Color? backgroundColor,
      Color? textColor,
      VoidCallback? onTap,
      bool showDropdownIcon = true,
      PlanBadgeSize size = PlanBadgeSize.medium,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: PlanBadge(
              planName: planName,
              planType: planType,
              backgroundColor: backgroundColor,
              textColor: textColor,
              onTap: onTap,
              showDropdownIcon: showDropdownIcon,
              size: size,
            ),
          ),
        ),
      );
    }

    group('Basic Rendering', () {
      testWidgets('should render plan name', (tester) async {
        await tester.pumpWidget(buildTestWidget(planName: 'Plan Básico'));

        expect(find.text('Plan Básico'), findsOneWidget);
      });

      testWidgets('should render dropdown icon by default', (tester) async {
        await tester.pumpWidget(buildTestWidget(planName: 'Plan Básico'));

        expect(find.byIcon(AccrueIcons.chevronDown), findsOneWidget);
      });

      testWidgets('should hide dropdown icon when showDropdownIcon is false',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(planName: 'Plan Básico', showDropdownIcon: false),
        );

        expect(find.byIcon(AccrueIcons.chevronDown), findsNothing);
      });
    });

    group('Plan Types', () {
      testWidgets('should apply basic plan color', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(planName: 'Básico', planType: PlanType.basic),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(PlanBadge),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, AccrueColors.planBasic);
      });

      testWidgets('should apply professional plan color', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
              planName: 'Profesional', planType: PlanType.professional),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(PlanBadge),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, AccrueColors.planProfessional);
      });

      testWidgets('should apply enterprise plan color', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
              planName: 'Empresarial', planType: PlanType.enterprise),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(PlanBadge),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, AccrueColors.planEnterprise);
      });
    });

    group('Custom Colors', () {
      testWidgets('should apply custom background color', (tester) async {
        const customColor = Colors.purple;

        await tester.pumpWidget(
          buildTestWidget(planName: 'Custom', backgroundColor: customColor),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(PlanBadge),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, customColor);
      });

      testWidgets('custom color should override planType color',
          (tester) async {
        const customColor = Colors.orange;

        await tester.pumpWidget(
          buildTestWidget(
            planName: 'Custom',
            planType: PlanType.basic,
            backgroundColor: customColor,
          ),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(PlanBadge),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, customColor);
      });

      testWidgets('should apply custom text color', (tester) async {
        const customTextColor = Colors.black;

        await tester.pumpWidget(
          buildTestWidget(planName: 'Custom', textColor: customTextColor),
        );

        final text = tester.widget<Text>(find.text('Custom'));
        expect(text.style?.color, customTextColor);
      });
    });

    group('Interaction', () {
      testWidgets('should be tappable when onTap is provided', (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          buildTestWidget(planName: 'Plan', onTap: () => tapped = true),
        );

        await tester.tap(find.byType(PlanBadge));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });

      testWidgets('should wrap with InkWell when onTap is provided',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(planName: 'Plan', onTap: () {}),
        );

        expect(
          find.descendant(
            of: find.byType(PlanBadge),
            matching: find.byType(InkWell),
          ),
          findsOneWidget,
        );
      });

      testWidgets('should not wrap with InkWell when onTap is null',
          (tester) async {
        await tester.pumpWidget(buildTestWidget(planName: 'Plan'));

        expect(
          find.descendant(
            of: find.byType(PlanBadge),
            matching: find.byType(InkWell),
          ),
          findsNothing,
        );
      });
    });

    group('Sizes', () {
      testWidgets('should render with small size', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(planName: 'Plan', size: PlanBadgeSize.small),
        );

        expect(find.byType(PlanBadge), findsOneWidget);
      });

      testWidgets('should render with medium size', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(planName: 'Plan'),
        );

        expect(find.byType(PlanBadge), findsOneWidget);
      });

      testWidgets('should render with large size', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(planName: 'Plan', size: PlanBadgeSize.large),
        );

        expect(find.byType(PlanBadge), findsOneWidget);
      });
    });
  });

  group('PlanType', () {
    test('basic should have correct color', () {
      expect(PlanType.basic.color, AccrueColors.planBasic);
    });

    test('professional should have correct color', () {
      expect(PlanType.professional.color, AccrueColors.planProfessional);
    });

    test('enterprise should have correct color', () {
      expect(PlanType.enterprise.color, AccrueColors.planEnterprise);
    });
  });

  group('PlanBadgeSize', () {
    test('small should have smallest padding', () {
      expect(
        PlanBadgeSize.small.horizontalPadding,
        lessThan(PlanBadgeSize.medium.horizontalPadding),
      );
    });

    test('large should have largest padding', () {
      expect(
        PlanBadgeSize.large.horizontalPadding,
        greaterThan(PlanBadgeSize.medium.horizontalPadding),
      );
    });

    test('all sizes should have valid padding values', () {
      for (final size in PlanBadgeSize.values) {
        expect(size.horizontalPadding, greaterThan(0));
        expect(size.verticalPadding, greaterThan(0));
        expect(size.iconSize, greaterThan(0));
        expect(size.iconGap, greaterThanOrEqualTo(0));
      }
    });
  });
}
