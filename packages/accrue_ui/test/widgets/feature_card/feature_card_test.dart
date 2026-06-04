import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FeatureCard', () {
    Widget buildTestWidget({
      required IconData icon,
      required String title,
      String? description,
      Color? iconBackgroundColor,
      Color? iconColor,
      VoidCallback? onTap,
      Widget? trailing,
      bool showArrow = true,
      EdgeInsetsGeometry? padding,
      Color? backgroundColor,
      double? borderRadius,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: FeatureCard(
              icon: icon,
              title: title,
              description: description,
              iconBackgroundColor: iconBackgroundColor,
              iconColor: iconColor,
              onTap: onTap,
              trailing: trailing,
              showArrow: showArrow,
              padding: padding,
              backgroundColor: backgroundColor,
              borderRadius: borderRadius,
            ),
          ),
        ),
      );
    }

    group('Basic Rendering', () {
      testWidgets('should render title', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(icon: Icons.star, title: 'Feature Title'),
        );

        expect(find.text('Feature Title'), findsOneWidget);
      });

      testWidgets('should render description when provided', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.star,
            title: 'Feature Title',
            description: 'Feature description text',
          ),
        );

        expect(find.text('Feature description text'), findsOneWidget);
      });

      testWidgets('should not render description when null', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(icon: Icons.star, title: 'Feature Title'),
        );

        // Only title should be present
        expect(find.byType(Text), findsOneWidget);
      });

      testWidgets('should render icon', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(icon: Icons.star, title: 'Feature Title'),
        );

        expect(find.byIcon(Icons.star), findsOneWidget);
      });

      testWidgets('should render arrow by default', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(icon: Icons.star, title: 'Feature Title'),
        );

        expect(find.byIcon(AccrueIcons.chevronRight), findsOneWidget);
      });

      testWidgets('should hide arrow when showArrow is false', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.star,
            title: 'Feature Title',
            showArrow: false,
          ),
        );

        expect(find.byIcon(AccrueIcons.chevronRight), findsNothing);
      });
    });

    group('Custom Styling', () {
      testWidgets('should apply custom icon color', (tester) async {
        const customColor = Colors.red;

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.star,
            title: 'Feature Title',
            iconColor: customColor,
          ),
        );

        final icon = tester.widget<Icon>(find.byIcon(Icons.star));
        expect(icon.color, customColor);
      });

      testWidgets('should apply custom background color', (tester) async {
        const customColor = Colors.grey;

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.star,
            title: 'Feature Title',
            backgroundColor: customColor,
          ),
        );

        final containers = tester.widgetList<Container>(find.byType(Container));
        final mainContainer = containers.first;
        final decoration = mainContainer.decoration! as BoxDecoration;
        expect(decoration.color, customColor);
      });
    });

    group('Trailing Widget', () {
      testWidgets('should render trailing widget when provided',
          (tester) async {
        const trailingKey = Key('trailing');

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.star,
            title: 'Feature Title',
            trailing: const Icon(Icons.verified, key: trailingKey),
          ),
        );

        expect(find.byKey(trailingKey), findsOneWidget);
        expect(find.byIcon(AccrueIcons.chevronRight), findsNothing);
      });
    });

    group('Interaction', () {
      testWidgets('should be tappable when onTap is provided', (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.star,
            title: 'Feature Title',
            onTap: () => tapped = true,
          ),
        );

        await tester.tap(find.byType(FeatureCard));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });

      testWidgets('should wrap with InkWell when onTap is provided',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.star,
            title: 'Feature Title',
            onTap: () {},
          ),
        );

        expect(
          find.descendant(
            of: find.byType(FeatureCard),
            matching: find.byType(InkWell),
          ),
          findsOneWidget,
        );
      });

      testWidgets('should not wrap with InkWell when onTap is null',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(icon: Icons.star, title: 'Feature Title'),
        );

        expect(
          find.descendant(
            of: find.byType(FeatureCard),
            matching: find.byType(InkWell),
          ),
          findsNothing,
        );
      });
    });
  });

  group('FeatureCardSimple', () {
    Widget buildTestWidget({
      required IconData icon,
      required String title,
      String? description,
      Color? iconBackgroundColor,
      Color? iconColor,
      VoidCallback? onTap,
      bool showArrow = true,
      EdgeInsetsGeometry? padding,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: FeatureCardSimple(
              icon: icon,
              title: title,
              description: description,
              iconBackgroundColor: iconBackgroundColor,
              iconColor: iconColor,
              onTap: onTap,
              showArrow: showArrow,
              padding: padding,
            ),
          ),
        ),
      );
    }

    testWidgets('should render title', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(icon: Icons.star, title: 'Simple Feature'),
      );

      expect(find.text('Simple Feature'), findsOneWidget);
    });

    testWidgets('should render description when provided', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(
          icon: Icons.star,
          title: 'Simple Feature',
          description: 'Simple description',
        ),
      );

      expect(find.text('Simple description'), findsOneWidget);
    });

    testWidgets('should render arrow by default', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(icon: Icons.star, title: 'Simple Feature'),
      );

      expect(find.byIcon(AccrueIcons.chevronRight), findsOneWidget);
    });

    testWidgets('should be tappable when onTap is provided', (tester) async {
      var tapped = false;

      await tester.pumpWidget(
        buildTestWidget(
          icon: Icons.star,
          title: 'Simple Feature',
          onTap: () => tapped = true,
        ),
      );

      await tester.tap(find.byType(FeatureCardSimple));
      await tester.pumpAndSettle();

      expect(tapped, isTrue);
    });
  });
}
