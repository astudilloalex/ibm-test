import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

sealed class CreateCompanyEvent extends Equatable {
  const CreateCompanyEvent();
}

/// Initializes the bloc: loads countries.
final class InitCreateCompanyEvent extends CreateCompanyEvent {
  const InitCreateCompanyEvent();

  @override
  List<Object?> get props => [];
}

/// User selected a country.
final class CountryChangedEvent extends CreateCompanyEvent {
  const CountryChangedEvent(this.country);

  final Country country;

  @override
  List<Object?> get props => [country];
}

/// User selected a document type.
final class DocumentTypeChangedEvent extends CreateCompanyEvent {
  const DocumentTypeChangedEvent(this.documentType);

  final PersonDocumentType documentType;

  @override
  List<Object?> get props => [documentType];
}

/// User selected a start date.
final class DateChangedEvent extends CreateCompanyEvent {
  const DateChangedEvent(this.date);

  final DateTime date;

  @override
  List<Object?> get props => [date];
}

/// User toggled the juridical person switch.
final class JuridicalPersonChangedEvent extends CreateCompanyEvent {
  const JuridicalPersonChangedEvent(this.value);

  final bool value;

  @override
  List<Object?> get props => [value];
}

/// User pressed the create button.
final class SubmitCreateCompanyEvent extends CreateCompanyEvent {
  const SubmitCreateCompanyEvent();

  @override
  List<Object?> get props => [];
}
