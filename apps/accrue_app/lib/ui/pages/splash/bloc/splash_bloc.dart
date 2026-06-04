import 'package:accrue_app/ui/pages/splash/bloc/splash_event.dart';
import 'package:accrue_app/ui/pages/splash/bloc/splash_state.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:app_logging/app_logging.dart';
import 'package:auth_module/auth_module.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc({
    required SecureStorageService secureStorageService,
    required UserService userService,
    required AuthSessionProvider authSessionProvider,
  }) : _secureStorageService = secureStorageService,
       _userService = userService,
       _authSessionProvider = authSessionProvider,
       super(const SplashState()) {
    AppLogging.I.info('SplashBloc created', name: 'Bloc');
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    add(const CheckAuthStatusEvent());
  }

  final SecureStorageService _secureStorageService;
  final UserService _userService;
  final AuthSessionProvider _authSessionProvider;

  @override
  Future<void> close() {
    AppLogging.I.info('SplashBloc closed', name: 'Bloc');
    return super.close();
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<SplashState> emit,
  ) async {
    if (isClosed) return;
    emit(state.copyWith(isLoading: true, authStatus: AuthStatus.checking));
    Failure? fail;
    AuthSession? authSession;
    try {
      // Verify if refresh token exists
      final String? refreshToken = await _secureStorageService
          .getRefreshToken();

      if (refreshToken == null || refreshToken.isEmpty) {
        // No refresh token, user needs to login
        emit(
          state.copyWith(
            isLoading: false,
            authStatus: AuthStatus.unauthenticated,
          ),
        );
        return;
      }

      // Validate refresh token by calling the refresh endpoint
      final Either<Failure, AuthSession> result = await _userService
          .refreshToken(refreshToken: refreshToken);

      result.fold(
        (failure) {
          fail = failure;
        },
        (data) {
          authSession = data;
        },
      );
      if (fail != null) {
        // Refresh token is invalid, clear tokens and redirect to login
        AppLogging.I.warning(
          'Refresh token validation failed: ${fail!.message}',
          name: 'Bloc',
        );
        await _secureStorageService.clearTokens();
        emit(
          state.copyWith(
            isLoading: false,
            authStatus: AuthStatus.unauthenticated,
          ),
        );
        return;
      }
      // Refresh token is valid, save new tokens and mark as authenticated
      await _secureStorageService.saveAccessToken(authSession!.accessToken);
      await _secureStorageService.saveRefreshToken(authSession!.refreshToken);
      _authSessionProvider.currentSession = authSession;
      emit(
        state.copyWith(isLoading: false, authStatus: AuthStatus.authenticated),
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        error: e,
        stackTrace: stackTrace,
        name: 'Bloc',
      );
      // In case of error, clear tokens and redirect to login
      await _secureStorageService.clearTokens();
      emit(
        state.copyWith(
          isLoading: false,
          authStatus: AuthStatus.unauthenticated,
        ),
      );
    }
  }
}
