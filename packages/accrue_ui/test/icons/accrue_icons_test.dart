import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AccrueIcons', () {
    group('Navigation Icons', () {
      test('home icons should be defined', () {
        expect(AccrueIcons.home, isA<IconData>());
        expect(AccrueIcons.homeFilled, isA<IconData>());
        expect(AccrueIcons.home, isNot(AccrueIcons.homeFilled));
      });

      test('reports icons should be defined', () {
        expect(AccrueIcons.reports, isA<IconData>());
        expect(AccrueIcons.reportsFilled, isA<IconData>());
      });

      test('finances icons should be defined', () {
        expect(AccrueIcons.finances, isA<IconData>());
        expect(AccrueIcons.financesFilled, isA<IconData>());
      });

      test('settings icons should be defined', () {
        expect(AccrueIcons.settings, isA<IconData>());
        expect(AccrueIcons.settingsFilled, isA<IconData>());
      });

      test('help icons should be defined', () {
        expect(AccrueIcons.help, isA<IconData>());
        expect(AccrueIcons.helpFilled, isA<IconData>());
      });
    });

    group('Financial Icons', () {
      test('sales icon should be defined', () {
        expect(AccrueIcons.sales, isA<IconData>());
      });

      test('expenses icon should be defined', () {
        expect(AccrueIcons.expenses, isA<IconData>());
      });

      test('invoices icon should be defined', () {
        expect(AccrueIcons.invoices, isA<IconData>());
      });

      test('balance icon should be defined', () {
        expect(AccrueIcons.balance, isA<IconData>());
      });

      test('money icon should be defined', () {
        expect(AccrueIcons.money, isA<IconData>());
      });

      test('transaction icon should be defined', () {
        expect(AccrueIcons.transaction, isA<IconData>());
      });
    });

    group('Company Icons', () {
      test('company icons should be defined', () {
        expect(AccrueIcons.company, isA<IconData>());
        expect(AccrueIcons.companyFilled, isA<IconData>());
      });

      test('addCompany icon should be defined', () {
        expect(AccrueIcons.addCompany, isA<IconData>());
      });

      test('organization icon should be defined', () {
        expect(AccrueIcons.organization, isA<IconData>());
      });
    });

    group('User Icons', () {
      test('user icons should be defined', () {
        expect(AccrueIcons.user, isA<IconData>());
        expect(AccrueIcons.userFilled, isA<IconData>());
      });

      test('users icons should be defined', () {
        expect(AccrueIcons.users, isA<IconData>());
        expect(AccrueIcons.usersFilled, isA<IconData>());
      });

      test('addUser icon should be defined', () {
        expect(AccrueIcons.addUser, isA<IconData>());
      });
    });

    group('Action Icons', () {
      test('add icon should be defined', () {
        expect(AccrueIcons.add, isA<IconData>());
      });

      test('edit icon should be defined', () {
        expect(AccrueIcons.edit, isA<IconData>());
      });

      test('delete icon should be defined', () {
        expect(AccrueIcons.delete, isA<IconData>());
      });

      test('search icon should be defined', () {
        expect(AccrueIcons.search, isA<IconData>());
      });

      test('filter icon should be defined', () {
        expect(AccrueIcons.filter, isA<IconData>());
      });

      test('more icon should be defined', () {
        expect(AccrueIcons.more, isA<IconData>());
      });

      test('close icon should be defined', () {
        expect(AccrueIcons.close, isA<IconData>());
      });

      test('check icon should be defined', () {
        expect(AccrueIcons.check, isA<IconData>());
      });

      test('chevron icons should be defined', () {
        expect(AccrueIcons.chevronDown, isA<IconData>());
        expect(AccrueIcons.chevronRight, isA<IconData>());
      });

      test('arrowForward icon should be defined', () {
        expect(AccrueIcons.arrowForward, isA<IconData>());
      });

      test('refresh icon should be defined', () {
        expect(AccrueIcons.refresh, isA<IconData>());
      });
    });

    group('Status Icons', () {
      test('success icons should be defined', () {
        expect(AccrueIcons.success, isA<IconData>());
        expect(AccrueIcons.successOutlined, isA<IconData>());
      });

      test('warning icon should be defined', () {
        expect(AccrueIcons.warning, isA<IconData>());
      });

      test('error icons should be defined', () {
        expect(AccrueIcons.error, isA<IconData>());
        expect(AccrueIcons.errorOutlined, isA<IconData>());
      });

      test('info icons should be defined', () {
        expect(AccrueIcons.info, isA<IconData>());
        expect(AccrueIcons.infoOutlined, isA<IconData>());
      });
    });

    group('Feature Icons', () {
      test('featureReports icon should be defined', () {
        expect(AccrueIcons.featureReports, isA<IconData>());
      });

      test('featureInvoicing icon should be defined', () {
        expect(AccrueIcons.featureInvoicing, isA<IconData>());
      });

      test('featureGuides icon should be defined', () {
        expect(AccrueIcons.featureGuides, isA<IconData>());
      });

      test('featureSecurity icon should be defined', () {
        expect(AccrueIcons.featureSecurity, isA<IconData>());
      });

      test('featureSupport icon should be defined', () {
        expect(AccrueIcons.featureSupport, isA<IconData>());
      });

      test('featureManagement icon should be defined', () {
        expect(AccrueIcons.featureManagement, isA<IconData>());
      });
    });

    group('Plan Icons', () {
      test('plan icons should be defined', () {
        expect(AccrueIcons.plan, isA<IconData>());
        expect(AccrueIcons.planFilled, isA<IconData>());
      });

      test('upgrade icon should be defined', () {
        expect(AccrueIcons.upgrade, isA<IconData>());
      });

      test('star icons should be defined', () {
        expect(AccrueIcons.star, isA<IconData>());
        expect(AccrueIcons.starFilled, isA<IconData>());
      });
    });

    group('Misc Icons', () {
      test('calendar icon should be defined', () {
        expect(AccrueIcons.calendar, isA<IconData>());
      });

      test('clock icon should be defined', () {
        expect(AccrueIcons.clock, isA<IconData>());
      });

      test('notification icons should be defined', () {
        expect(AccrueIcons.notification, isA<IconData>());
        expect(AccrueIcons.notificationFilled, isA<IconData>());
      });

      test('link icons should be defined', () {
        expect(AccrueIcons.link, isA<IconData>());
        expect(AccrueIcons.externalLink, isA<IconData>());
      });

      test('download icon should be defined', () {
        expect(AccrueIcons.download, isA<IconData>());
      });

      test('upload icon should be defined', () {
        expect(AccrueIcons.upload, isA<IconData>());
      });

      test('clipboard icon should be defined', () {
        expect(AccrueIcons.clipboard, isA<IconData>());
      });
    });

    group('Helper Methods', () {
      testWidgets('iconWidget should create Icon with correct properties',
          (tester) async {
        const testColor = Colors.red;
        const testSize = 32.0;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: AccrueIcons.iconWidget(
                AccrueIcons.home,
                color: testColor,
                size: testSize,
              ),
            ),
          ),
        );

        final iconFinder = find.byType(Icon);
        expect(iconFinder, findsOneWidget);

        final icon = tester.widget<Icon>(iconFinder);
        expect(icon.icon, AccrueIcons.home);
        expect(icon.color, testColor);
        expect(icon.size, testSize);
      });

      testWidgets('iconWidget should use default size when not specified',
          (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: AccrueIcons.iconWidget(AccrueIcons.home),
            ),
          ),
        );

        final icon = tester.widget<Icon>(find.byType(Icon));
        expect(icon.size, 24);
      });

      testWidgets('circleIcon should create circular container with icon',
          (tester) async {
        const backgroundColor = Colors.blue;
        const size = 48.0;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: AccrueIcons.circleIcon(
                AccrueIcons.check,
                backgroundColor: backgroundColor,
                size: size,
              ),
            ),
          ),
        );

        final containerFinder = find.byType(Container);
        expect(containerFinder, findsOneWidget);

        final iconFinder = find.byType(Icon);
        expect(iconFinder, findsOneWidget);

        final icon = tester.widget<Icon>(iconFinder);
        expect(icon.icon, AccrueIcons.check);
        expect(icon.color, Colors.white);
      });

      testWidgets('squareIcon should create rounded square container with icon',
          (tester) async {
        const backgroundColor = Colors.green;
        const iconColor = Colors.white;

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: AccrueIcons.squareIcon(
                AccrueIcons.settings,
                backgroundColor: backgroundColor,
              ),
            ),
          ),
        );

        final containerFinder = find.byType(Container);
        expect(containerFinder, findsOneWidget);

        final iconFinder = find.byType(Icon);
        expect(iconFinder, findsOneWidget);

        final icon = tester.widget<Icon>(iconFinder);
        expect(icon.icon, AccrueIcons.settings);
        expect(icon.color, iconColor);
      });
    });
  });
}
