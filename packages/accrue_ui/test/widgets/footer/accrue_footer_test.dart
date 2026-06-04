import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccrueFooter', () {
    Widget buildTestWidget({
      required String copyrightText,
      List<AccrueFooterLink> links = const [],
      Color? backgroundColor,
      bool showTopBorder = true,
      EdgeInsetsGeometry? padding,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Column(
            children: [
              const Spacer(),
              AccrueFooter(
                copyrightText: copyrightText,
                links: links,
                backgroundColor: backgroundColor,
                showTopBorder: showTopBorder,
                padding: padding,
              ),
            ],
          ),
        ),
      );
    }

    group('Basic Rendering', () {
      testWidgets('should render copyright text', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(copyrightText: '© 2024 Accrue'),
        );

        expect(find.text('© 2024 Accrue'), findsOneWidget);
      });

      testWidgets('should render with default background', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(copyrightText: '© 2024 Accrue'),
        );

        expect(find.byType(AccrueFooter), findsOneWidget);
      });

      testWidgets('should apply custom background color', (tester) async {
        const testColor = Colors.grey;

        await tester.pumpWidget(
          buildTestWidget(
            copyrightText: '© 2024 Accrue',
            backgroundColor: testColor,
          ),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(AccrueFooter),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, testColor);
      });
    });

    group('Links', () {
      testWidgets('should render links', (tester) async {
        final links = [
          const AccrueFooterLink(label: 'Privacidad'),
          const AccrueFooterLink(label: 'Términos'),
        ];

        await tester.pumpWidget(
          buildTestWidget(
            copyrightText: '© 2024 Accrue',
            links: links,
          ),
        );

        expect(find.text('Privacidad'), findsOneWidget);
        expect(find.text('Términos'), findsOneWidget);
      });

      testWidgets('should call onTap when link is tapped', (tester) async {
        var tapped = false;

        final links = [
          AccrueFooterLink(label: 'Privacidad', onTap: () => tapped = true),
        ];

        await tester.pumpWidget(
          buildTestWidget(
            copyrightText: '© 2024 Accrue',
            links: links,
          ),
        );

        await tester.tap(find.text('Privacidad'));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });

      testWidgets('should render multiple links', (tester) async {
        final links = [
          const AccrueFooterLink(label: 'Link 1'),
          const AccrueFooterLink(label: 'Link 2'),
          const AccrueFooterLink(label: 'Link 3'),
        ];

        await tester.pumpWidget(
          buildTestWidget(
            copyrightText: '© 2024 Accrue',
            links: links,
          ),
        );

        expect(find.text('Link 1'), findsOneWidget);
        expect(find.text('Link 2'), findsOneWidget);
        expect(find.text('Link 3'), findsOneWidget);
      });
    });

    group('Border', () {
      testWidgets('should show top border when showTopBorder is true',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            copyrightText: '© 2024 Accrue',
          ),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(AccrueFooter),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.border, isNotNull);
      });

      testWidgets('should hide top border when showTopBorder is false',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            copyrightText: '© 2024 Accrue',
            showTopBorder: false,
          ),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(AccrueFooter),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.border, isNull);
      });
    });

    group('Padding', () {
      testWidgets('should apply custom padding', (tester) async {
        const customPadding = EdgeInsets.all(32);

        await tester.pumpWidget(
          buildTestWidget(
            copyrightText: '© 2024 Accrue',
            padding: customPadding,
          ),
        );

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(AccrueFooter),
            matching: find.byType(Container).first,
          ),
        );

        expect(container.padding, customPadding);
      });
    });
  });

  group('AccrueFooterLink', () {
    test('should create with required properties', () {
      const link = AccrueFooterLink(label: 'Test');

      expect(link.label, 'Test');
      expect(link.onTap, isNull);
    });

    test('should create with optional onTap', () {
      final link = AccrueFooterLink(label: 'Test', onTap: () {});

      expect(link.onTap, isNotNull);
    });
  });
}
