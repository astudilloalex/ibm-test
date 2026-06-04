import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:subscription_module/subscription_module.dart';
import 'package:workspace_module/ui/pages/workspace_gate/bloc/workspace_gate_event.dart';
import 'package:workspace_module/ui/pages/workspace_gate/bloc/workspace_gate_state.dart';

class WorkspaceGateBloc extends Bloc<WorkspaceGateEvent, WorkspaceGateState> {
  WorkspaceGateBloc({
    required SubscriptionService subscriptionService,
    required CompanyService companyService,
  }) : _subscriptionService = subscriptionService,
       _companyService = companyService,
       super(const WorkspaceGateState()) {
    AppLogging.I.info('WorkspaceGateBloc created', name: 'Bloc');
    on<InitWorkspaceGateEvent>(_onInitWorkspaceGateEvent);
    add(const InitWorkspaceGateEvent());
  }

  final SubscriptionService _subscriptionService;
  final CompanyService _companyService;

  @override
  Future<void> close() {
    AppLogging.I.info('WorkspaceGateBloc closed', name: 'Bloc');
    return super.close();
  }

  Future<void> _onInitWorkspaceGateEvent(
    InitWorkspaceGateEvent event,
    Emitter<WorkspaceGateState> emit,
  ) async {
    if (isClosed) return;
    Failure? failure;
    List<Company> companies = [];
    Subscription? subscription;
    try {
      emit(
        state.copyWith(
          isLoading: true,
          companies: companies,
          currentSubscription: Optional.of(subscription),
          failure: Optional.of(failure),
        ),
      );
      final List<dynamic> results = await Future.wait([
        _subscriptionService.getCurrentSubscription(),
        _companyService.getAll(),
      ]);
      final Either<Failure, Subscription?> subscriptionResult =
          results[0] as Either<Failure, Subscription?>;
      final Either<Failure, List<Company>> companyResult =
          results[1] as Either<Failure, List<Company>>;
      subscriptionResult.fold(
        (fail) => failure = fail,
        (data) => subscription = data,
      );
      if (failure != null) return;
      companyResult.fold((fail) => failure = fail, (data) => companies = data);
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
            companies: companies,
            currentSubscription: Optional.of(subscription),
            failure: Optional.of(failure),
          ),
        );
      }
    }
  }
}
