import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

final class SignUpState extends Equatable {
  const SignUpState({
    this.documentTypes = const <PersonDocumentType>[],
    this.failure,
    this.isLoading = false,
    this.countries = const <Country>[],
    this.selectedCountryCode,
    this.selectedDocumentTypeCode,
    this.visiblePassword = false,
    this.termsAccepted = false,
    this.user,
  });

  final List<PersonDocumentType> documentTypes;
  final Failure? failure;
  final bool isLoading;
  final List<Country> countries;
  final String? selectedCountryCode;
  final String? selectedDocumentTypeCode;
  final bool visiblePassword;
  final bool termsAccepted;
  final User? user;

  @override
  List<Object?> get props {
    return [
      documentTypes,
      failure,
      isLoading,
      countries,
      selectedCountryCode,
      selectedDocumentTypeCode,
      visiblePassword,
      termsAccepted,
      user,
    ];
  }

  SignUpState copyWith({
    List<PersonDocumentType>? documentTypes,
    Optional<Failure?>? failure,
    bool? isLoading,
    List<Country>? countries,
    Optional<String?>? selectedCountryCode,
    Optional<String?>? selectedDocumentTypeCode,
    bool? visiblePassword,
    bool? termsAccepted,
    Optional<User?>? user,
  }) {
    return SignUpState(
      documentTypes: documentTypes ?? this.documentTypes,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
      isLoading: isLoading ?? this.isLoading,
      countries: countries ?? this.countries,
      selectedCountryCode: selectedCountryCode == null
          ? this.selectedCountryCode
          : selectedCountryCode.isPresent
          ? selectedCountryCode.value
          : null,
      selectedDocumentTypeCode: selectedDocumentTypeCode == null
          ? this.selectedDocumentTypeCode
          : selectedDocumentTypeCode.isPresent
          ? selectedDocumentTypeCode.value
          : null,
      visiblePassword: visiblePassword ?? this.visiblePassword,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      user: user == null
          ? this.user
          : user.isPresent
          ? user.value
          : null,
    );
  }
}
