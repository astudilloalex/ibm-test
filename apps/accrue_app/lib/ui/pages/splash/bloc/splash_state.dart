import 'package:equatable/equatable.dart';

enum AuthStatus { initial, checking, authenticated, unauthenticated }

final class SplashState extends Equatable {
  const SplashState({
    this.isLoading = false,
    this.authStatus = AuthStatus.initial,
  });

  final bool isLoading;
  final AuthStatus authStatus;

  SplashState copyWith({bool? isLoading, AuthStatus? authStatus}) {
    return SplashState(
      isLoading: isLoading ?? this.isLoading,
      authStatus: authStatus ?? this.authStatus,
    );
  }

  @override
  List<Object?> get props {
    return [isLoading, authStatus];
  }
}
