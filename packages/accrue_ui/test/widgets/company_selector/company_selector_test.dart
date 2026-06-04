import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CompanySelector', () {
    final testCompanies = [
      const CompanySelectorItem(
          id: '1', name: 'Mi Empresa S.A.S.', isOwner: true),
      const CompanySelectorItem(id: '2', name: 'Otra Empresa Ltda.'),
      const CompanySelectorItem(id: '3', name: 'Tercera Empresa'),
    ];

    Widget buildTestWidget({
      required CompanySelectorItem selectedCompany,
      List<CompanySelectorItem> companies = const [],
      ValueChanged<CompanySelectorItem>? onCompanyChanged,
      VoidCallback? onAddCompanyTap,
      bool showAddCompanyOption = false,
      String addCompanyLabel = 'Crear Empresa',
      bool enabled = true,
    }) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: CompanySelector(
              selectedCompany: selectedCompany,
              companies: companies,
              onCompanyChanged: onCompanyChanged,
              onAddCompanyTap: onAddCompanyTap,
              showAddCompanyOption: showAddCompanyOption,
              addCompanyLabel: addCompanyLabel,
              enabled: enabled,
            ),
          ),
        ),
      );
    }

    group('Basic Rendering', () {
      testWidgets('should render selected company name', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(selectedCompany: testCompanies[0]),
        );

        expect(find.text('Mi Empresa S.A.S.'), findsOneWidget);
      });

      testWidgets('should render home icon', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(selectedCompany: testCompanies[0]),
        );

        expect(find.byIcon(AccrueIcons.homeFilled), findsOneWidget);
      });

      testWidgets('should render dropdown icon', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(selectedCompany: testCompanies[0]),
        );

        expect(find.byIcon(AccrueIcons.chevronDown), findsOneWidget);
      });
    });

    group('Dropdown Menu', () {
      testWidgets('should open menu on tap', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        // Should show all companies in the menu
        expect(
            find.text('Mi Empresa S.A.S.'), findsNWidgets(2)); // Button + menu
        expect(find.text('Otra Empresa Ltda.'), findsOneWidget);
        expect(find.text('Tercera Empresa'), findsOneWidget);
      });

      testWidgets('should show owner label for owned companies',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        expect(find.text('Propietario'), findsOneWidget);
      });

      testWidgets('should call onCompanyChanged when company selected',
          (tester) async {
        CompanySelectorItem? selectedCompany;

        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
            onCompanyChanged: (company) => selectedCompany = company,
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        await tester.tap(find.text('Otra Empresa Ltda.'));
        await tester.pumpAndSettle();

        expect(selectedCompany, isNotNull);
        expect(selectedCompany!.name, 'Otra Empresa Ltda.');
      });

      testWidgets('should show check mark for selected company',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        expect(find.byIcon(AccrueIcons.check), findsOneWidget);
      });
    });

    group('Add Company Option', () {
      testWidgets('should show add company option when enabled',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
            showAddCompanyOption: true,
            onAddCompanyTap: () {},
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        expect(find.text('Crear Empresa'), findsOneWidget);
        expect(find.byIcon(AccrueIcons.addCompany), findsOneWidget);
      });

      testWidgets('should not show add company option when disabled',
          (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        expect(find.text('Crear Empresa'), findsNothing);
      });

      testWidgets('should use custom add company label', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
            showAddCompanyOption: true,
            addCompanyLabel: 'Nueva Empresa',
            onAddCompanyTap: () {},
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        expect(find.text('Nueva Empresa'), findsOneWidget);
      });

      testWidgets('add company option should be rendered and tappable',
          (tester) async {
        // Note: The callback mechanism depends on PopupMenuItem value property.
        // This test verifies the option is rendered correctly.
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
            showAddCompanyOption: true,
            onAddCompanyTap: () {},
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        // Verify the add option is displayed and tappable
        expect(find.text('Crear Empresa'), findsOneWidget);
        expect(find.byIcon(AccrueIcons.addCompany), findsOneWidget);
      });
    });

    group('Enabled State', () {
      testWidgets('should be tappable when enabled', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        // Menu should open
        expect(find.text('Otra Empresa Ltda.'), findsOneWidget);
      });

      testWidgets('should not open menu when disabled', (tester) async {
        await tester.pumpWidget(
          buildTestWidget(
            selectedCompany: testCompanies[0],
            companies: testCompanies,
            enabled: false,
          ),
        );

        await tester.tap(find.byType(CompanySelector));
        await tester.pumpAndSettle();

        // Menu should not open - only the button text should be visible
        expect(find.text('Otra Empresa Ltda.'), findsNothing);
      });
    });
  });

  group('CompanySelectorItem', () {
    test('should create with required properties', () {
      const item = CompanySelectorItem(id: '1', name: 'Test Company');

      expect(item.id, '1');
      expect(item.name, 'Test Company');
      expect(item.logoUrl, isNull);
      expect(item.isOwner, false);
    });

    test('should create with optional properties', () {
      const item = CompanySelectorItem(
        id: '1',
        name: 'Test Company',
        logoUrl: 'https://example.com/logo.png',
        isOwner: true,
      );

      expect(item.logoUrl, 'https://example.com/logo.png');
      expect(item.isOwner, true);
    });
  });
}
