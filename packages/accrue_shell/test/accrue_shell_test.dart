import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_shell/accrue_shell.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:subscription_module/src/application/subscription_service.dart';

class MockSecureStorageService extends Mock implements SecureStorageService {}

class MockSubscriptionService extends Mock implements SubscriptionService {}

class MockRoleService extends Mock implements RoleService {}

void main() {
  late MockRoleService mockRoleService;
  late MockSubscriptionService mockSubscriptionService;
  late MockSecureStorageService mockSecureStorageService;

  setUp(() {
    mockRoleService = MockRoleService();
    mockSubscriptionService = MockSubscriptionService();
    mockSecureStorageService = MockSecureStorageService();
  });

  group('ShellBloc', () {
    test('initial state should have correct defaults', () {
      final bloc = ShellBloc(
        roleService: mockRoleService,
        subscriptionService: mockSubscriptionService,
        secureStorageService: mockSecureStorageService,
      );
      expect(bloc.state.isLoading, isFalse);
      expect(bloc.state.activeCompany, isNull);
      expect(bloc.state.companies, isEmpty);
      expect(bloc.state.currentSubscription, isNull);
      expect(bloc.state.user, isNull);
      bloc.close();
    });

    test('should update companies on UpdateCompaniesEvent', () async {
      final bloc = ShellBloc(
        roleService: mockRoleService,
        secureStorageService: mockSecureStorageService,
      );

      bloc.add(const UpdateCompaniesEvent(companies: []));
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(bloc.state.companies, isEmpty);
      bloc.close();
    });
  });

  group('ShellState', () {
    test('copyWith should preserve unchanged values', () {
      const state = ShellState(isLoading: true);
      final newState = state.copyWith(isLoading: false);

      expect(newState.isLoading, isFalse);
      expect(newState.companies, isEmpty);
    });

    test('hasMultipleCompanies should return correct value', () {
      const stateWithNoCompanies = ShellState();
      expect(stateWithNoCompanies.hasMultipleCompanies, isFalse);
    });

    test('currentPlanName should return null when no subscription', () {
      const state = ShellState();
      expect(state.currentPlanName, isNull);
    });
  });

  group('ShellData', () {
    test('should have correct equality', () {
      const data1 = ShellData();
      const data2 = ShellData();

      expect(data1, equals(data2));
    });

    test('copyWith should work correctly', () {
      const data = ShellData();
      final newData = data.copyWith(companies: []);

      expect(newData.companies, isEmpty);
    });
  });
}
