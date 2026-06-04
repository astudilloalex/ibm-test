import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:app_logging/app_logging.dart';
import 'package:auth_module/src/application/auth_session_provider.dart';
import 'package:auth_module/src/application/user_service.dart';
import 'package:auth_module/src/domain/entities/auth_session.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_event.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc({
    required UserService userService,
    required SecureStorageService secureStorageService,
    required AuthSessionProvider authSessionProvider,
    User? user,
  }) : _userService = userService,
       _secureStorageService = secureStorageService,
       _authSessionProvider = authSessionProvider,
       super(const SignInState()) {
    AppLogging.I.info('SignInBloc created', name: 'Bloc');
    on<InitSignInEvent>(_onInitSignInEvent);
    on<ToggleVisiblePasswordSignInEvent>(_onToggleVisiblePasswordSignInEvent);
    on<ToggleRememberMeSignInEvent>(_onToggleRememberMeSignInEvent);
    on<SubmitSignInEvent>(_onSubmitSignInEvent);
    add(const InitSignInEvent());
    emailController.text = user?.email ?? '';
  }

  final UserService _userService;
  final SecureStorageService _secureStorageService;
  final AuthSessionProvider _authSessionProvider;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Future<void> close() {
    emailController.dispose();
    passwordController.dispose();
    AppLogging.I.info('SignInBloc closed', name: 'Bloc');
    return super.close();
  }

  void _onInitSignInEvent(InitSignInEvent event, Emitter<SignInState> emit) {
    emit(state.copyWith(rememberMe: !kIsWeb));
  }

  void _onToggleVisiblePasswordSignInEvent(
    ToggleVisiblePasswordSignInEvent event,
    Emitter<SignInState> emit,
  ) {
    emit(state.copyWith(visiblePassword: !state.visiblePassword));
  }

  void _onToggleRememberMeSignInEvent(
    ToggleRememberMeSignInEvent event,
    Emitter<SignInState> emit,
  ) {
    emit(state.copyWith(rememberMe: !state.rememberMe));
  }

  Future<void> _onSubmitSignInEvent(
    SubmitSignInEvent event,
    Emitter<SignInState> emit,
  ) async {
    if (isClosed) return;
    if (!(formKey.currentState?.validate() ?? false)) return;
    Failure? failure;
    AuthSession? authSession;
    try {
      emit(
        state.copyWith(
          isLoading: true,
          failure: Optional.empty<Failure?>(),
          authSession: Optional.empty<AuthSession?>(),
        ),
      );
      final Either<Failure, AuthSession> response = await _userService.signIn(
        email: emailController.text,
        password: passwordController.text,
      );
      response.fold(
        (fail) {
          failure = fail;
        },
        (data) {
          authSession = data;
        },
      );
      if (authSession == null) return;
      await _secureStorageService.saveAccessToken(authSession!.accessToken);
      if (state.rememberMe) {
        await _secureStorageService.saveRefreshToken(authSession!.refreshToken);
      }
      _authSessionProvider.currentSession = authSession;
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.blocError,
        stackTrace: stackTrace,
        error: e,
        name: 'Bloc',
      );
    } finally {
      if (!isClosed) {
        emit(
          state.copyWith(
            isLoading: false,
            failure: Optional.of(failure),
            authSession: Optional.of(authSession),
          ),
        );
      }
    }
  }
}
