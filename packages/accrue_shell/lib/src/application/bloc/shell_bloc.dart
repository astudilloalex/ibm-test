// ignore_for_file: implementation_imports
import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_shell/src/application/bloc/shell_event.dart';
import 'package:accrue_shell/src/application/bloc/shell_state.dart';
import 'package:accrue_storage/accrue_storage.dart';
import 'package:app_logging/app_logging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/subscription_module.dart';

/// BLoC for managing the shell state.
///
/// Handles active company, subscription data, and user information
/// that is displayed in the shell layout.
class ShellBloc extends Bloc<ShellEvent, ShellState> {
  ShellBloc({
    SubscriptionService? subscriptionService,
    required RoleService roleService,
    required SecureStorageService secureStorageService,
  }) : _subscriptionService = subscriptionService,
       _roleService = roleService,
       _secureStorageService = secureStorageService,
       super(const ShellState()) {
    on<InitShellEvent>(_onInitShellEvent);
    on<ChangeActiveCompanyEvent>(_onChangeActiveCompanyEvent);
    on<UpdateCompaniesEvent>(_onUpdateCompaniesEvent);
    on<UpdateSubscriptionEvent>(_onUpdateSubscriptionEvent);
    on<UpdateUserEvent>(_onUpdateUserEvent);
  }

  final SubscriptionService? _subscriptionService;
  final RoleService _roleService;
  final SecureStorageService _secureStorageService;

  Future<void> _onInitShellEvent(
    InitShellEvent event,
    Emitter<ShellState> emit,
  ) async {
    if (isClosed) return;
    // Set initial data from event
    emit(
      state.copyWith(
        companies: event.companies,
        user: event.user,
        isLoading: false,
      ),
    );
  }

  Future<void> _onChangeActiveCompanyEvent(
    ChangeActiveCompanyEvent event,
    Emitter<ShellState> emit,
  ) async {
    if (isClosed) return;
    List<Role> roles = [];
    Failure? failure;
    emit(
      state.copyWith(
        activeCompany: event.company,
        roles: roles,
        isLoading: true,
        failure: Optional.of(failure),
      ),
    );
    try {
      await _secureStorageService.saveCompanyCode(event.company.code);
      final Either<Failure, List<Role>> result = await _roleService.getMyRoles(
        includePermissions: false,
      );
      result.fold(
        (fail) {
          failure = fail;
        },
        (data) {
          roles = data;
        },
      );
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
            roles: roles,
            isLoading: false,
            failure: Optional.of(failure),
          ),
        );
      }
    }
  }

  void _onUpdateCompaniesEvent(
    UpdateCompaniesEvent event,
    Emitter<ShellState> emit,
  ) {
    if (isClosed) return;
    emit(state.copyWith(companies: event.companies));
  }

  Future<void> _onUpdateSubscriptionEvent(
    UpdateSubscriptionEvent event,
    Emitter<ShellState> emit,
  ) async {
    if (isClosed || _subscriptionService == null) return;

    try {
      final result = await _subscriptionService.getCurrentSubscription();
      if (!isClosed) {
        result.fold(
          (_) => null, // Ignore failure silently
          (subscription) =>
              emit(state.copyWith(currentSubscription: subscription)),
        );
      }
    } catch (_) {
      // Silently ignore errors
    }
  }

  void _onUpdateUserEvent(UpdateUserEvent event, Emitter<ShellState> emit) {
    if (isClosed) return;
    emit(state.copyWith(user: event.user, clearUser: event.user == null));
  }
}
