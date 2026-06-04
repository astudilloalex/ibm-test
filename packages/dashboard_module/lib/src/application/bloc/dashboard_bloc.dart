import 'package:dashboard_module/src/application/bloc/dashboard_event.dart';
import 'package:dashboard_module/src/application/bloc/dashboard_state.dart';
import 'package:dashboard_module/src/domain/failures/dashboard_failure.dart';
import 'package:dashboard_module/src/domain/usecases/get_dashboard_overview_usecase.dart';
import 'package:dashboard_module/src/domain/usecases/refresh_dashboard_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc({
    required GetDashboardOverviewUseCase getDashboardOverviewUseCase,
    required RefreshDashboardUseCase refreshDashboardUseCase,
  }) : _getDashboardOverviewUseCase = getDashboardOverviewUseCase,
       _refreshDashboardUseCase = refreshDashboardUseCase,
       super(const DashboardState()) {
    on<DashboardStarted>(_onDashboardStarted);
    on<DashboardRefreshed>(_onDashboardRefreshed);
  }

  final GetDashboardOverviewUseCase _getDashboardOverviewUseCase;
  final RefreshDashboardUseCase _refreshDashboardUseCase;

  Future<void> _onDashboardStarted(
    DashboardStarted event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading, clearFailure: true));

    try {
      final overview = await _getDashboardOverviewUseCase();
      emit(
        state.copyWith(
          status: DashboardStatus.loaded,
          overview: overview,
          clearFailure: true,
        ),
      );
    } on DashboardFailure catch (failure) {
      emit(
        state.copyWith(
          status: DashboardStatus.failure,
          failure: failure,
        ),
      );
    }
  }

  Future<void> _onDashboardRefreshed(
    DashboardRefreshed event,
    Emitter<DashboardState> emit,
  ) async {
    emit(state.copyWith(status: DashboardStatus.loading, clearFailure: true));

    try {
      final overview = await _refreshDashboardUseCase();
      emit(
        state.copyWith(
          status: DashboardStatus.loaded,
          overview: overview,
          clearFailure: true,
        ),
      );
    } on DashboardFailure catch (failure) {
      emit(
        state.copyWith(
          status: DashboardStatus.failure,
          failure: failure,
        ),
      );
    }
  }
}
