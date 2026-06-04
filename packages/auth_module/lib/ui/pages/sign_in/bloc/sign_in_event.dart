import 'package:equatable/equatable.dart';

sealed class SignInEvent extends Equatable {
  const SignInEvent();
}

final class InitSignInEvent extends SignInEvent {
  const InitSignInEvent();

  @override
  List<Object?> get props => [];
}

final class ToggleVisiblePasswordSignInEvent extends SignInEvent {
  const ToggleVisiblePasswordSignInEvent();

  @override
  List<Object?> get props => [];
}

final class SubmitSignInEvent extends SignInEvent {
  const SubmitSignInEvent();

  @override
  List<Object?> get props => [];
}

final class ToggleRememberMeSignInEvent extends SignInEvent {
  const ToggleRememberMeSignInEvent();

  @override
  List<Object?> get props => [];
}
