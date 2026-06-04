import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';
import 'package:dashboard_module/src/domain/failures/dashboard_failure.dart';
import 'package:equatable/equatable.dart';

class DashboardState extends Equatable {
  const DashboardState({
    this.status = DashboardStatus.initial,
    this.overview = const DashboardOverview(),
    this.failure,
  });

  final DashboardStatus status;
  final DashboardOverview overview;
  final DashboardFailure? failure;

  bool get isInitial => status == DashboardStatus.initial;
  bool get isLoading => status == DashboardStatus.loading;
  bool get isLoaded => status == DashboardStatus.loaded;
  bool get hasError => status == DashboardStatus.failure;

  DashboardState copyWith({
    DashboardStatus? status,
    DashboardOverview? overview,
    DashboardFailure? failure,
    bool clearFailure = false,
  }) {
    return DashboardState(
      status: status ?? this.status,
      overview: overview ?? this.overview,
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }

  @override
  List<Object?> get props => <Object?>[status, overview, failure];
}

enum DashboardStatus { initial, loading, loaded, failure }
