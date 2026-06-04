import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

final class SelectWorkspaceState extends Equatable {
  const SelectWorkspaceState({
    this.canCreateCompany = false,
    this.isLoading = false,
    this.failure,
    this.companies = const <Company>[],
    this.selectedCompany,
  });

  final bool canCreateCompany;
  final bool isLoading;
  final Failure? failure;
  final List<Company> companies;
  final Company? selectedCompany;

  SelectWorkspaceState copyWith({
    bool? canCreateCompany,
    bool? isLoading,
    Optional<Failure?>? failure,
    List<Company>? companies,
    Optional<Company?>? selectedCompany,
  }) {
    return SelectWorkspaceState(
      canCreateCompany: canCreateCompany ?? this.canCreateCompany,
      isLoading: isLoading ?? this.isLoading,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
      companies: companies ?? this.companies,
      selectedCompany: selectedCompany == null
          ? this.selectedCompany
          : selectedCompany.isPresent
          ? selectedCompany.value
          : null,
    );
  }

  @override
  List<Object?> get props => [
    canCreateCompany,
    isLoading,
    failure,
    companies,
    selectedCompany,
  ];
}
