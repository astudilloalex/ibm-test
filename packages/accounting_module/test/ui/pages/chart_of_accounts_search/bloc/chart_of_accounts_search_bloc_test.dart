import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_bloc.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class MockChartOfAccountsService extends Mock
    implements ChartOfAccountsService {}

class FakeChartOfAccount extends Fake implements ChartOfAccount {}

class FakeFailure extends Fake implements Failure {}

void main() {
  late MockChartOfAccountsService service;

  setUpAll(() {
    registerFallbackValue(FakeChartOfAccount());
  });

  setUp(() {
    service = MockChartOfAccountsService();
  });

  group('ChartOfAccountsSearchBloc', () {
    test('initial state is correct', () {
      final bloc = ChartOfAccountsSearchBloc(chartOfAccountsService: service);
      expect(bloc.state, const ChartOfAccountsSearchState());
      expect(bloc.state.canSearch, isFalse);
    });

    blocTest<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      'emits correct state on SearchQueryChangedEvent',
      build: () => ChartOfAccountsSearchBloc(chartOfAccountsService: service),
      act: (bloc) => bloc.add(
        const SearchQueryChangedEvent(
          searchTerm: 'Code',
          active: true,
          accountTypes: [AccountType.asset],
          levels: [1],
        ),
      ),
      expect: () => [
        const ChartOfAccountsSearchState(
          searchTerm: 'Code',
          active: true,
          accountTypes: [AccountType.asset],
          levels: [1],
        ),
      ],
      verify: (bloc) {
        expect(bloc.state.canSearch, isTrue);
      },
    );

    blocTest<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      'emits default state on ClearFiltersEvent',
      build: () => ChartOfAccountsSearchBloc(chartOfAccountsService: service),
      seed: () => const ChartOfAccountsSearchState(
        searchTerm: 'test',
        active: false,
        accountTypes: [AccountType.liability],
        levels: [2],
      ),
      act: (bloc) => bloc.add(const ClearFiltersEvent()),
      expect: () => [const ChartOfAccountsSearchState()],
    );

    blocTest<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      'does nothing on SubmitSearchEvent if canSearch is false',
      build: () => ChartOfAccountsSearchBloc(chartOfAccountsService: service),
      act: (bloc) => bloc.add(const SubmitSearchEvent()),
      expect: () => [],
      verify: (_) {
        verifyNever(
          () => service.search(
            limit: any(named: 'limit'),
            searchTerm: any(named: 'searchTerm'),
            active: any(named: 'active'),
            accountTypes: any(named: 'accountTypes'),
            levels: any(named: 'levels'),
          ),
        );
      },
    );

    blocTest<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      'emits [loading, success] on successful SubmitSearchEvent',
      build: () {
        when(
          () => service.search(
            searchTerm: 'Asset',
            active: true,
            accountTypes: [AccountType.asset],
            levels: [1],
          ),
        ).thenAnswer((_) async => Right([FakeChartOfAccount()]));
        return ChartOfAccountsSearchBloc(chartOfAccountsService: service);
      },
      seed: () => const ChartOfAccountsSearchState(
        searchTerm: 'Asset',
        active: true,
        accountTypes: [AccountType.asset],
        levels: [1],
      ),
      act: (bloc) => bloc.add(const SubmitSearchEvent()),
      expect: () => [
        const ChartOfAccountsSearchState(
          searchTerm: 'Asset',
          active: true,
          accountTypes: [AccountType.asset],
          levels: [1],
          isLoading: true,
        ),
        isA<ChartOfAccountsSearchState>()
            .having((s) => s.isLoading, 'isLoading', false)
            .having((s) => s.hasSearched, 'hasSearched', true)
            .having((s) => s.results.length, 'results length', 1),
      ],
    );

    blocTest<ChartOfAccountsSearchBloc, ChartOfAccountsSearchState>(
      'emits [loading, failure] on failed SubmitSearchEvent',
      build: () {
        when(
          () => service.search(
            searchTerm: 'Asset',
            active: true,
            accountTypes: [AccountType.asset],
            levels: [1],
          ),
        ).thenAnswer((_) async => Left(FakeFailure()));
        return ChartOfAccountsSearchBloc(chartOfAccountsService: service);
      },
      seed: () => const ChartOfAccountsSearchState(
        searchTerm: 'Asset',
        active: true,
        accountTypes: [AccountType.asset],
        levels: [1],
      ),
      act: (bloc) => bloc.add(const SubmitSearchEvent()),
      expect: () => [
        const ChartOfAccountsSearchState(
          searchTerm: 'Asset',
          active: true,
          accountTypes: [AccountType.asset],
          levels: [1],
          isLoading: true,
        ),
        isA<ChartOfAccountsSearchState>()
            .having((s) => s.isLoading, 'isLoading', false)
            .having((s) => s.hasSearched, 'hasSearched', true)
            .having((s) => s.failure, 'failure', isNotNull),
      ],
    );
  });
}
