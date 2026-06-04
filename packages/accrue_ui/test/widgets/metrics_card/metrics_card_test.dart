import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('MetricsCard', () {
    Widget buildTestWidget({
      required IconData icon,
      required String label,
      required String value,
      Color? iconColor,
      Color? iconBackgroundColor,
      String? subtitle,
      String? footer,
      Widget? footerWidget,
      VoidCallback? onTap,
      EdgeInsetsGeometry? padding,
      double? minWidth,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: MetricsCard(
              icon: icon,
              label: label,
              value: value,
              iconColor: iconColor,
              iconBackgroundColor: iconBackgroundColor,
              subtitle: subtitle,
              footer: footer,
              footerWidget: footerWidget,
              onTap: onTap,
              padding: padding,
              minWidth: minWidth,
            ),
          ),
        ),
      );
    }

    group('Basic Rendering', () {
      testWidgets('should render label', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
          ),
        );

        expect(find.text('Ventas'), findsOneWidget);
      });

      testWidgets('should render value', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$1,234.56',
          ),
        );

        expect(find.text('\$1,234.56'), findsOneWidget);
      });

      testWidgets('should render icon', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
          ),
        );

        expect(find.byIcon(Icons.trending_up), findsOneWidget);
      });

      testWidgets('should render subtitle when provided', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            subtitle: 'este mes',
          ),
        );

        expect(find.text('este mes'), findsOneWidget);
      });

      testWidgets('should not render subtitle when null', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
          ),
        );

        expect(find.text('este mes'), findsNothing);
      });
    });

    group('Footer', () {
      testWidgets('should render footer text when provided', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            footer: 'Transacciones: 0/500',
          ),
        );

        expect(find.text('Transacciones: 0/500'), findsOneWidget);
      });

      testWidgets('should render footer widget when provided', (tester) async {
        const footerKey = Key('footer');

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            footerWidget: const Text('Custom Footer', key: footerKey),
          ),
        );

        expect(find.byKey(footerKey), findsOneWidget);
      });

      testWidgets('footer widget should override footer text', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            footer: 'Text Footer',
            footerWidget: const Text('Widget Footer'),
          ),
        );

        expect(find.text('Widget Footer'), findsOneWidget);
        expect(find.text('Text Footer'), findsNothing);
      });

      testWidgets('should render divider when footer is present',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            footer: 'Some footer',
          ),
        );

        expect(find.byType(Divider), findsOneWidget);
      });
    });

    group('Custom Styling', () {
      testWidgets('should apply custom icon color', (tester) async {
        const customColor = Colors.green;

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            iconColor: customColor,
          ),
        );

        final icon = tester.widget<Icon>(find.byIcon(Icons.trending_up));
        expect(icon.color, customColor);
      });

      testWidgets('should respect minWidth constraint', (tester) async {
        const minWidth = 200.0;

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            minWidth: minWidth,
          ),
        );

        final size = tester.getSize(find.byType(MetricsCard));
        expect(size.width, greaterThanOrEqualTo(minWidth));
      });
    });

    group('Interaction', () {
      testWidgets('should be tappable when onTap is provided', (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            onTap: () => tapped = true,
          ),
        );

        await tester.tap(find.byType(MetricsCard));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });

      testWidgets('should wrap with InkWell when onTap is provided',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            icon: Icons.trending_up,
            label: 'Ventas',
            value: '\$0.00',
            onTap: () {},
          ),
        );

        expect(
          find.descendant(
            of: find.byType(MetricsCard),
            matching: find.byType(InkWell),
          ),
          findsOneWidget,
        );
      });
    });
  });

  group('MetricsCardRow', () {
    testWidgets('should render multiple metrics', (tester) async {
      const metrics = [
        MetricsCardData(
          icon: Icons.trending_up,
          label: 'Ventas',
          value: '\$100',
        ),
        MetricsCardData(
          icon: Icons.receipt,
          label: 'Gastos',
          value: '\$50',
        ),
      ];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: MetricsCardRow(metrics: metrics),
            ),
          ),
        ),
      );

      expect(find.text('Ventas'), findsOneWidget);
      expect(find.text('Gastos'), findsOneWidget);
      expect(find.text('\$100'), findsOneWidget);
      expect(find.text('\$50'), findsOneWidget);
    });

    testWidgets('should use custom spacing', (tester) async {
      const metrics = [
        MetricsCardData(
          icon: Icons.trending_up,
          label: 'Ventas',
          value: '\$100',
        ),
        MetricsCardData(
          icon: Icons.receipt,
          label: 'Gastos',
          value: '\$50',
        ),
      ];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: MetricsCardRow(
                metrics: metrics,
                spacing: 32,
              ),
            ),
          ),
        ),
      );

      expect(find.byType(MetricsCardRow), findsOneWidget);
    });
  });

  group('MetricsCardData', () {
    test('should create with required properties', () {
      const data = MetricsCardData(
        icon: Icons.star,
        label: 'Test',
        value: '\$0',
      );

      expect(data.icon, Icons.star);
      expect(data.label, 'Test');
      expect(data.value, '\$0');
      expect(data.iconColor, isNull);
      expect(data.subtitle, isNull);
      expect(data.footer, isNull);
      expect(data.onTap, isNull);
    });

    test('should create with optional properties', () {
      final data = MetricsCardData(
        icon: Icons.star,
        label: 'Test',
        value: '\$0',
        iconColor: Colors.red,
        subtitle: 'subtitle',
        footer: 'footer',
        onTap: () {},
      );

      expect(data.iconColor, Colors.red);
      expect(data.subtitle, 'subtitle');
      expect(data.footer, 'footer');
      expect(data.onTap, isNotNull);
    });
  });
}
