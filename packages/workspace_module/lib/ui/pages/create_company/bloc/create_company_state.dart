import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

final class CreateCompanyState extends Equatable {
  const CreateCompanyState({
    this.isLoading = false,
    this.isSubmitting = false,
    this.isSuccess = false,
    this.failure,
    this.countries = const <Country>[],
    this.documentTypes = const <PersonDocumentType>[],
    this.selectedCountry,
    this.selectedDocumentType,
    this.selectedDate,
    this.isJuridicalPerson = true,
  });

  final bool isLoading;
  final bool isSubmitting;
  final bool isSuccess;
  final Failure? failure;
  final List<Country> countries;
  final List<PersonDocumentType> documentTypes;
  final Country? selectedCountry;
  final PersonDocumentType? selectedDocumentType;
  final DateTime? selectedDate;
  final bool isJuridicalPerson;

  CreateCompanyState init() {
    return const CreateCompanyState();
  }

  CreateCompanyState copyWith({
    bool? isLoading,
    bool? isSubmitting,
    bool? isSuccess,
    Optional<Failure?>? failure,
    List<Country>? countries,
    List<PersonDocumentType>? documentTypes,
    Optional<Country?>? selectedCountry,
    Optional<PersonDocumentType?>? selectedDocumentType,
    Optional<DateTime?>? selectedDate,
    bool? isJuridicalPerson,
  }) {
    return CreateCompanyState(
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
      countries: countries ?? this.countries,
      documentTypes: documentTypes ?? this.documentTypes,
      selectedCountry: selectedCountry == null
          ? this.selectedCountry
          : selectedCountry.isPresent
          ? selectedCountry.value
          : null,
      selectedDocumentType: selectedDocumentType == null
          ? this.selectedDocumentType
          : selectedDocumentType.isPresent
          ? selectedDocumentType.value
          : null,
      selectedDate: selectedDate == null
          ? this.selectedDate
          : selectedDate.isPresent
          ? selectedDate.value
          : null,
      isJuridicalPerson: isJuridicalPerson ?? this.isJuridicalPerson,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    isSubmitting,
    isSuccess,
    failure,
    countries,
    documentTypes,
    selectedCountry,
    selectedDocumentType,
    selectedDate,
    isJuridicalPerson,
  ];
}
