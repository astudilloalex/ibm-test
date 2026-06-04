import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/chart_of_accounts_search_page.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';

class MockChartOfAccountsService extends Mock
    implements ChartOfAccountsService {}

void main() {
  late MockChartOfAccountsService service;

  setUpAll(() {
    GetIt.I.registerFactory<ChartOfAccountsService>(() => service);
  });

  setUp(() {
    service = MockChartOfAccountsService();
  });

  tearDownAll(() {
    GetIt.I.reset();
  });

  Widget buildSubject() {
    return const MaterialApp(
      home: Scaffold(body: ChartOfAccountsSearchPage()),
      localizationsDelegates: [
        DefaultMaterialLocalizations.delegate,
        DefaultWidgetsLocalizations.delegate,
        AppLocalizations
            .delegate, // Assuming this is available or mocked in actual tests
      ],
    );
  }

  group('ChartOfAccountsSearchPage', () {
    testWidgets('renders search filters and initial state correctly', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject());

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Status: '), findsOneWidget);
      expect(find.byType(SegmentedButton<bool?>), findsOneWidget);
      expect(find.text('Types: '), findsOneWidget);
      expect(find.text('Level: '), findsOneWidget);

      // Search button is disabled initially
      final searchButton = tester.widget<FilledButton>(
        find.byType(FilledButton),
      );
      expect(searchButton.onPressed, isNull);

      // Verify no results yet
      expect(
        find.text('Enter filters and press Search to find accounts.'),
        findsOneWidget,
      );
    });

    testWidgets('enables search button when filter is selected', (
      tester,
    ) async {
      await tester.pumpWidget(buildSubject());

      // Enter search term
      await tester.enterText(find.byType(TextField), 'Test Code');
      await tester.pumpAndSettle();

      final searchButton = tester.widget<FilledButton>(
        find.byType(FilledButton),
      );
      expect(searchButton.onPressed, isNotNull);
    });

    testWidgets('displays results on successful search', (tester) async {
      when(
        () => service.search(
          searchTerm: 'Test',
          accountTypes: const [],
          levels: const [],
        ),
      ).thenAnswer(
        (_) async => Right([
          ChartOfAccount(
            id: 1,
            code: '1000',
            customCode: '1000',
            name: 'Test Account',
            active: true,
            accountType: AccountType.asset,
            level: 1,
            creationDate: DateTime(2020),
            updateDate: DateTime(2020),
          ),
        ]),
      );

      await tester.pumpWidget(buildSubject());

      // Enter search term
      await tester.enterText(find.byType(TextField), 'Test');
      await tester.pumpAndSettle();

      // Tap search button
      await tester.tap(find.byType(FilledButton));

      await tester.pumpAndSettle(); // Finish loading

      // Verify result
      expect(find.text('Test Account'), findsOneWidget);
      expect(find.text('1000'), findsOneWidget);
      expect(find.text('ACTIVE'), findsOneWidget);
      expect(find.byIcon(Icons.folder), findsOneWidget);
    });
  });
}
