import 'package:accrue_directory/accrue_directory.dart';
import 'package:equatable/equatable.dart';

sealed class SelectWorkspaceEvent extends Equatable {
  const SelectWorkspaceEvent();
}

/// Initializes the bloc
final class InitSelectWorkspaceEvent extends SelectWorkspaceEvent {
  const InitSelectWorkspaceEvent();

  @override
  List<Object?> get props => [];
}

/// User pressed "Entrar" on a company.
final class EnterCompanyEvent extends SelectWorkspaceEvent {
  const EnterCompanyEvent(this.company);

  final Company company;

  @override
  List<Object?> get props => [company];
}
