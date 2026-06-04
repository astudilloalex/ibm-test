import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

sealed class ChartOfAccountsSearchEvent extends Equatable {
  const ChartOfAccountsSearchEvent();

  @override
  List<Object?> get props => [];
}

class SearchQueryChangedEvent extends ChartOfAccountsSearchEvent {
  const SearchQueryChangedEvent({
    this.searchTerm,
    this.active,
    this.accountTypes,
    this.levels,
  });

  final String? searchTerm;
  final bool? active;
  final List<AccountType>? accountTypes;
  final List<int>? levels;

  @override
  List<Object?> get props => [searchTerm, active, accountTypes, levels];
}

class ClearFiltersEvent extends ChartOfAccountsSearchEvent {
  const ClearFiltersEvent();
}

class SubmitSearchEvent extends ChartOfAccountsSearchEvent {
  const SubmitSearchEvent();
}
