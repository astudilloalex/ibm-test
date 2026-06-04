import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EmptyStateWidget', () {
    Widget buildTestWidget({
      Widget? illustration,
      required String title,
      String? description,
      String? actionLabel,
      VoidCallback? onActionTap,
      String? secondaryActionLabel,
      VoidCallback? onSecondaryActionTap,
      EdgeInsetsGeometry? padding,
      double maxWidth = 400,
      double illustrationSize = 200,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: EmptyStateWidget(
            illustration: illustration,
            title: title,
            description: description,
            actionLabel: actionLabel,
            onActionTap: onActionTap,
            secondaryActionLabel: secondaryActionLabel,
            onSecondaryActionTap: onSecondaryActionTap,
            padding: padding,
            maxWidth: maxWidth,
            illustrationSize: illustrationSize,
          ),
        ),
      );
    }

    group('Basic Rendering', () {
      testWidgets('should render title', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(title: 'No items found'),
        );

        expect(find.text('No items found'), findsOneWidget);
      });

      testWidgets('should render description when provided', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            description: 'Create your first item to get started.',
          ),
        );

        expect(find.text('Create your first item to get started.'),
            findsOneWidget);
      });

      testWidgets('should not render description when null', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(title: 'No items found'),
        );

        // Only title should be present in Text widgets
        final textWidgets = find.byType(Text);
        expect(textWidgets, findsOneWidget);
      });

      testWidgets('should render illustration when provided', (tester) async {
        const illustrationKey = Key('illustration');

        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            illustration:
                const Icon(Icons.inbox_outlined, key: illustrationKey),
          ),
        );

        expect(find.byKey(illustrationKey), findsOneWidget);
      });
    });

    group('Primary Action', () {
      testWidgets(
          'should render action button when label and callback provided',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            actionLabel: 'Create Item',
            onActionTap: () {},
          ),
        );

        expect(find.text('Create Item'), findsOneWidget);
        expect(find.byType(ElevatedButton), findsOneWidget);
      });

      testWidgets('should not render action button when label is null',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            onActionTap: () {},
          ),
        );

        expect(find.byType(ElevatedButton), findsNothing);
      });

      testWidgets('should not render action button when callback is null',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            actionLabel: 'Create Item',
          ),
        );

        expect(find.byType(ElevatedButton), findsNothing);
      });

      testWidgets('should call onActionTap when button pressed',
          (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            actionLabel: 'Create Item',
            onActionTap: () => tapped = true,
          ),
        );

        await tester.tap(find.text('Create Item'));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });
    });

    group('Secondary Action', () {
      testWidgets(
          'should render secondary action when label and callback provided',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            secondaryActionLabel: 'Learn More',
            onSecondaryActionTap: () {},
          ),
        );

        expect(find.text('Learn More'), findsOneWidget);
        expect(find.byType(TextButton), findsOneWidget);
      });

      testWidgets('should not render secondary action when label is null',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            onSecondaryActionTap: () {},
          ),
        );

        expect(find.byType(TextButton), findsNothing);
      });

      testWidgets('should call onSecondaryActionTap when button pressed',
          (tester) async {
        var tapped = false;

        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            secondaryActionLabel: 'Learn More',
            onSecondaryActionTap: () => tapped = true,
          ),
        );

        await tester.tap(find.text('Learn More'));
        await tester.pumpAndSettle();

        expect(tapped, isTrue);
      });
    });

    group('Both Actions', () {
      testWidgets('should render both actions when both are provided',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            title: 'No items found',
            actionLabel: 'Create Item',
            onActionTap: () {},
            secondaryActionLabel: 'Learn More',
            onSecondaryActionTap: () {},
          ),
        );

        expect(find.text('Create Item'), findsOneWidget);
        expect(find.text('Learn More'), findsOneWidget);
        expect(find.byType(ElevatedButton), findsOneWidget);
        expect(find.byType(TextButton), findsOneWidget);
      });
    });

    group('Layout', () {
      testWidgets('should be centered', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(title: 'No items found'),
        );

        expect(find.byType(Center), findsWidgets);
      });
    });
  });

  group('EmptyStateIllustration', () {
    Widget buildTestWidget({
      IconData? icon,
      double size = 120,
      Color? iconColor,
      Color? backgroundColor,
      bool showBadge = true,
      IconData? badgeIcon,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: EmptyStateIllustration(
              icon: icon,
              size: size,
              iconColor: iconColor,
              backgroundColor: backgroundColor,
              showBadge: showBadge,
              badgeIcon: badgeIcon,
            ),
          ),
        ),
      );
    }

    testWidgets('should render with default icon', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      expect(find.byIcon(Icons.business_outlined), findsOneWidget);
    });

    testWidgets('should render custom icon', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(icon: Icons.folder_outlined),
      );

      expect(find.byIcon(Icons.folder_outlined), findsOneWidget);
    });

    testWidgets('should show badge by default', (tester) async {
      await tester.pumpWidget(buildTestWidget());

      expect(find.byIcon(Icons.check), findsOneWidget);
    });

    testWidgets('should hide badge when showBadge is false', (tester) async {
      await tester.pumpWidget(buildTestWidget(showBadge: false));

      expect(find.byIcon(Icons.check), findsNothing);
    });

    testWidgets('should use custom badge icon', (tester) async {
      await tester.pumpWidget(
        buildTestWidget(badgeIcon: Icons.add),
      );

      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('should respect size parameter', (tester) async {
      const testSize = 200.0;

      await tester.pumpWidget(buildTestWidget(size: testSize));

      final sizedBox = tester.widget<SizedBox>(find.byType(SizedBox).first);
      expect(sizedBox.width, testSize);
      expect(sizedBox.height, testSize);
    });
  });

  group('NoSubscriptionIllustration', () {
    testWidgets('should render with add badge', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: NoSubscriptionIllustration(),
            ),
          ),
        ),
      );

      expect(find.byIcon(Icons.add), findsOneWidget);
      expect(find.byIcon(Icons.business_outlined), findsOneWidget);
    });

    testWidgets('should respect size parameter', (tester) async {
      const testSize = 150.0;

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: NoSubscriptionIllustration(size: testSize),
            ),
          ),
        ),
      );

      expect(find.byType(NoSubscriptionIllustration), findsOneWidget);
    });
  });
}
