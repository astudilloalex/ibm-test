import 'package:accounting_module/src/application/chart_of_accounts_service.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_event.dart';
import 'package:accounting_module/ui/pages/chart_of_accounts_search/bloc/chart_of_accounts_search_state.dart';
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

class ChartOfAccountsSearchBloc
    extends Bloc<ChartOfAccountsSearchEvent, ChartOfAccountsSearchState> {
  ChartOfAccountsSearchBloc({
    required ChartOfAccountsService chartOfAccountsService,
  }) : _chartOfAccountsService = chartOfAccountsService,
       super(const ChartOfAccountsSearchState()) {
    on<SearchQueryChangedEvent>(_onSearchQueryChanged);
    on<ClearFiltersEvent>(_onClearFilters);
    on<SubmitSearchEvent>(_onSubmitSearch);
  }

  final ChartOfAccountsService _chartOfAccountsService;
  final TextEditingController searchController = TextEditingController();

  void _onSearchQueryChanged(
    SearchQueryChangedEvent event,
    Emitter<ChartOfAccountsSearchState> emit,
  ) {
    emit(
      state.copyWith(
        searchTerm: event.searchTerm != null
            ? Optional.of(event.searchTerm)
            : null,
        active: Optional.of(event.active),
        accountTypes: event.accountTypes,
        levels: event.levels,
      ),
    );
  }

  void _onClearFilters(
    ClearFiltersEvent event,
    Emitter<ChartOfAccountsSearchState> emit,
  ) {
    searchController.clear();
    emit(const ChartOfAccountsSearchState());
  }

  Future<void> _onSubmitSearch(
    SubmitSearchEvent event,
    Emitter<ChartOfAccountsSearchState> emit,
  ) async {
    if (isClosed || !state.canSearch) return;

    emit(state.copyWith(isLoading: true, failure: Optional.empty()));

    Failure? failure;
    List<ChartOfAccount> results = const [];

    try {
      final Either<Failure, List<ChartOfAccount>> response =
          await _chartOfAccountsService.search(
            searchTerm: state.searchTerm,
            active: state.active,
            accountTypes: state.accountTypes,
            levels: state.levels,
          );

      response.fold((fail) => failure = fail, (data) => results = data);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'ChartOfAccountsSearchBloc',
      );
      failure = ServiceFailure(
        code: DirectoryError.blocError,
        error: e,
        message: e.toString(),
        stackTrace: stackTrace,
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoading: false,
            hasSearched: true,
            results: results,
            failure: failure == null ? Optional.empty() : Optional.of(failure),
          ),
        );
      }
    }
  }

  @override
  Future<void> close() {
    searchController.dispose();
    return super.close();
  }
}
