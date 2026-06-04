import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccrueAppBar', () {
    Widget buildTestWidget({
      Widget? logoWidget,
      List<AccrueNavItem> navItems = const [],
      AccrueAppBarUser? user,
      VoidCallback? onHelpTap,
      Widget? trailing,
      double height = 64,
      Color? backgroundColor,
      bool showBorder = true,
    }) {
      return MaterialApp(
        home: Scaffold(
          appBar: AccrueAppBar(
            logoWidget: logoWidget,
            navItems: navItems,
            user: user,
            onHelpTap: onHelpTap,
            trailing: trailing,
            height: height,
            backgroundColor: backgroundColor,
            showBorder: showBorder,
          ),
          body: const SizedBox.shrink(),
        ),
      );
    }

    group('Basic Rendering', () {
      testWidgets('should render with default properties', (tester) async {
        await tester.pumpWidget(buildTestWidget());

        expect(find.byType(AccrueAppBar), findsOneWidget);
      });

      testWidgets('should render logo widget when provided', (tester) async {
        const logoKey = Key('logo');

        await tester.pumpWidget(
          buildTestWidget(logoWidget: const Text('Accrue', key: logoKey)),
        );

        expect(find.byKey(logoKey), findsOneWidget);
      });

      testWidgets('should respect height property', (tester) async {
        const testHeight = 80.0;

        await tester.pumpWidget(buildTestWidget(height: testHeight));

        final appBar = tester.widget<AccrueAppBar>(find.byType(AccrueAppBar));
        expect(appBar.preferredSize.height, testHeight);
      });

      testWidgets('should apply custom background color', (tester) async {
        const testColor = Colors.red;

        await tester.pumpWidget(buildTestWidget(backgroundColor: testColor));

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(AccrueAppBar),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.color, testColor);
      });
    });

    group('Navigation Items', () {
      testWidgets('should render navigation items', (tester) async {
        final navItems = [
          const AccrueNavItem(label: 'Inicio', isSelected: true),
          const AccrueNavItem(label: 'Reportes', isSelected: false),
          const AccrueNavItem(label: 'Finanzas', isSelected: false),
        ];

        await tester.pumpWidget(buildTestWidget(navItems: navItems));

        expect(find.text('Inicio'), findsOneWidget);
        expect(find.text('Reportes'), findsOneWidget);
        expect(find.text('Finanzas'), findsOneWidget);
      });

      testWidgets('should call onTap when nav item is tapped', (tester) async {
        var tapped = false;

        final navItems = [
          AccrueNavItem(
            label: 'Reportes',
            isSelected: false,
            onTap: () => tapped = true,
          ),
        ];

        await tester.pumpWidget(buildTestWidget(navItems: navItems));

        await tester.tap(find.text('Reportes'));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });

      testWidgets('should style selected nav item differently', (tester) async {
        final navItems = [
          const AccrueNavItem(label: 'Inicio', isSelected: true),
          const AccrueNavItem(label: 'Reportes', isSelected: false),
        ];

        await tester.pumpWidget(buildTestWidget(navItems: navItems));

        // Find the Text widgets
        final selectedText = tester.widget<Text>(find.text('Inicio'));
        final unselectedText = tester.widget<Text>(find.text('Reportes'));

        // Selected should have primary color
        expect(selectedText.style?.color, AccrueColors.primary);
        // Unselected should have secondary text color
        expect(unselectedText.style?.color, AccrueColors.textSecondary);
      });
    });

    group('User Section', () {
      testWidgets('should render user display name', (tester) async {
        const user = AccrueAppBarUser(displayName: 'María Gómez');

        await tester.pumpWidget(buildTestWidget(user: user));

        expect(find.text('María Gómez'), findsOneWidget);
      });

      testWidgets('should show initials when no photo URL', (tester) async {
        const user = AccrueAppBarUser(displayName: 'María Gómez');

        await tester.pumpWidget(buildTestWidget(user: user));

        // Should show initials MG
        expect(find.text('MG'), findsOneWidget);
      });

      testWidgets('should call onTap when user section is tapped',
          (tester) async {
        var tapped = false;

        final user = AccrueAppBarUser(
          displayName: 'María Gómez',
          onTap: () => tapped = true,
        );

        await tester.pumpWidget(buildTestWidget(user: user));

        await tester.tap(find.text('María Gómez'));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });

      testWidgets('should show dropdown icon', (tester) async {
        const user = AccrueAppBarUser(displayName: 'María Gómez');

        await tester.pumpWidget(buildTestWidget(user: user));

        expect(find.byIcon(AccrueIcons.chevronDown), findsWidgets);
      });
    });

    group('Help Button', () {
      testWidgets('should render help button when onHelpTap provided',
          (tester) async {
        await tester.pumpWidget(buildTestWidget(onHelpTap: () {}));

        expect(find.text('Ayuda'), findsOneWidget);
        expect(find.byIcon(AccrueIcons.help), findsOneWidget);
      });

      testWidgets('should not render help button when onHelpTap is null',
          (tester) async {
        await tester.pumpWidget(buildTestWidget());

        expect(find.text('Ayuda'), findsNothing);
      });

      testWidgets('should call onHelpTap when help button is tapped',
          (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          buildTestWidget(onHelpTap: () => tapped = true),
        );

        await tester.tap(find.text('Ayuda'));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });
    });

    group('Trailing Widget', () {
      testWidgets('should render trailing widget when provided',
          (tester) async {
        const trailingKey = Key('trailing');

        await tester.pumpWidget(
          buildTestWidget(
            trailing: const Icon(Icons.notifications, key: trailingKey),
          ),
        );

        expect(find.byKey(trailingKey), findsOneWidget);
      });
    });

    group('Border', () {
      testWidgets('should show border when showBorder is true', (tester) async {
        await tester.pumpWidget(buildTestWidget());

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(AccrueAppBar),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.border, isNotNull);
      });

      testWidgets('should hide border when showBorder is false',
          (tester) async {
        await tester.pumpWidget(buildTestWidget(showBorder: false));

        final container = tester.widget<Container>(
          find.descendant(
            of: find.byType(AccrueAppBar),
            matching: find.byType(Container).first,
          ),
        );

        final decoration = container.decoration! as BoxDecoration;
        expect(decoration.border, isNull);
      });
    });
  });

  group('AccrueNavItem', () {
    test('should create with required properties', () {
      const item = AccrueNavItem(label: 'Test', isSelected: true);

      expect(item.label, 'Test');
      expect(item.isSelected, true);
      expect(item.onTap, isNull);
    });

    test('should create with optional onTap', () {
      final item = AccrueNavItem(
        label: 'Test',
        isSelected: false,
        onTap: () {},
      );

      expect(item.onTap, isNotNull);
    });
  });

  group('AccrueAppBarUser', () {
    test('should create with required properties', () {
      const user = AccrueAppBarUser(displayName: 'John Doe');

      expect(user.displayName, 'John Doe');
      expect(user.photoUrl, isNull);
      expect(user.onTap, isNull);
    });

    test('should create with optional properties', () {
      final user = AccrueAppBarUser(
        displayName: 'John Doe',
        photoUrl: 'https://example.com/photo.jpg',
        onTap: () {},
      );

      expect(user.photoUrl, 'https://example.com/photo.jpg');
      expect(user.onTap, isNotNull);
    });
  });
}
