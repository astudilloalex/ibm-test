import 'package:equatable/equatable.dart';

sealed class WorkspaceGateEvent extends Equatable {
  const WorkspaceGateEvent();
}

final class InitWorkspaceGateEvent extends WorkspaceGateEvent {
  const InitWorkspaceGateEvent();

  @override
  List<Object?> get props => [];
}
