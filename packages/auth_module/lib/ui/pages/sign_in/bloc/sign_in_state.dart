import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:auth_module/src/domain/entities/auth_session.dart';
import 'package:equatable/equatable.dart';

final class SignInState extends Equatable {
  const SignInState({
    this.isLoading = false,
    this.visiblePassword = false,
    this.rememberMe = false,
    this.failure,
    this.authSession,
  });

  final bool isLoading;
  final bool visiblePassword;
  final bool rememberMe;
  final Failure? failure;
  final AuthSession? authSession;

  SignInState copyWith({
    bool? isLoading,
    bool? visiblePassword,
    bool? rememberMe,
    Optional<Failure?>? failure,
    Optional<AuthSession?>? authSession,
  }) {
    return SignInState(
      isLoading: isLoading ?? this.isLoading,
      visiblePassword: visiblePassword ?? this.visiblePassword,
      rememberMe: rememberMe ?? this.rememberMe,
      failure: failure == null
          ? this.failure
          : failure.isPresent
          ? failure.value
          : null,
      authSession: authSession == null
          ? this.authSession
          : authSession.isPresent
          ? authSession.value
          : null,
    );
  }

  @override
  List<Object?> get props {
    return [isLoading, visiblePassword, rememberMe, failure, authSession];
  }
}
