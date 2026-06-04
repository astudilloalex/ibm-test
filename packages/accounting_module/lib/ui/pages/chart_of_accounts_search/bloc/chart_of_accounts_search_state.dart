import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

final class ChartOfAccountsSearchState extends Equatable {
  const ChartOfAccountsSearchState({
    this.searchTerm,
    this.active,
    this.accountTypes = const [],
    this.levels = const [],
    this.results = const [],
    this.isLoading = false,
    this.hasSearched = false,
    this.failure,
  });

  final String? searchTerm;
  final bool? active;
  final List<AccountType> accountTypes;
  final List<int> levels;
  final List<ChartOfAccount> results;
  final bool isLoading;
  final bool hasSearched;
  final Failure? failure;

  bool get canSearch {
    final bool hasSearchTerm =
        searchTerm != null && searchTerm!.trim().isNotEmpty;
    final bool hasActive = active != null;
    final bool hasAccountTypes = accountTypes.isNotEmpty;
    final bool hasLevels = levels.isNotEmpty;
    return hasSearchTerm || hasActive || hasAccountTypes || hasLevels;
  }

  ChartOfAccountsSearchState copyWith({
    Optional<String?>? searchTerm,
    Optional<bool?>? active,
    List<AccountType>? accountTypes,
    List<int>? levels,
    List<ChartOfAccount>? results,
    bool? isLoading,
    bool? hasSearched,
    Optional<Failure?>? failure,
  }) {
    return ChartOfAccountsSearchState(
      searchTerm: searchTerm == null
          ? this.searchTerm
          : searchTerm.isPresent
          ? searchTerm.value
          : null,
      active: active == null
          ? this.active
          : active.isPresent
          ? active.value
          : null,
      accountTypes: accountTypes ?? this.accountTypes,
      levels: levels ?? this.levels,
      results: results ?? this.results,
      isLoading: isLoading ?? this.isLoading,
      hasSearched: hasSearched ?? this.hasSearched,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
    );
  }

  @override
  List<Object?> get props => [
    searchTerm,
    active,
    accountTypes,
    levels,
    results,
    isLoading,
    hasSearched,
    failure,
  ];
}
