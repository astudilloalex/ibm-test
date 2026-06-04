import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:auth_module/auth_module.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/select_workspace/bloc/select_workspace_event.dart';
import 'package:workspace_module/ui/pages/select_workspace/bloc/select_workspace_state.dart';

class SelectWorkspaceBloc
    extends Bloc<SelectWorkspaceEvent, SelectWorkspaceState> {
  SelectWorkspaceBloc({
    required List<Company> companies,
    required AuthSessionProvider authSessionProvider,
  }) : _authSessionProvider = authSessionProvider,
       super(SelectWorkspaceState(companies: companies)) {
    AppLogging.I.info('SelectWorkspaceBloc created', name: 'Bloc');
    on<EnterCompanyEvent>(_onEnterCompany);
    on<InitSelectWorkspaceEvent>(_onInitSelectWorkspaceEvent);
    add(const InitSelectWorkspaceEvent());
  }

  final AuthSessionProvider _authSessionProvider;

  @override
  Future<void> close() {
    AppLogging.I.info('SelectWorkspaceBloc closed', name: 'Bloc');
    return super.close();
  }

  void _onInitSelectWorkspaceEvent(
    InitSelectWorkspaceEvent event,
    Emitter<SelectWorkspaceState> emit,
  ) {
    if (isClosed) return;
    final bool canCreateCompany = !state.companies.any((element) {
      return element.createdByUser?.code ==
          _authSessionProvider.currentUser?.code;
    });
    emit(state.copyWith(canCreateCompany: canCreateCompany));
  }

  void _onEnterCompany(
    EnterCompanyEvent event,
    Emitter<SelectWorkspaceState> emit,
  ) {
    emit(state.copyWith(selectedCompany: Optional.of(event.company)));
  }
}
