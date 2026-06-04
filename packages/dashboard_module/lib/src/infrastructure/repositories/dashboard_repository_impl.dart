import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';
import 'package:dashboard_module/src/domain/failures/dashboard_failure.dart';
import 'package:dashboard_module/src/domain/repositories/i_dashboard_repository.dart';
import 'package:dashboard_module/src/infrastructure/datasources/local/dashboard_cache_data_source.dart';
import 'package:dashboard_module/src/infrastructure/datasources/remote/dashboard_remote_data_source.dart';
import 'package:dashboard_module/src/infrastructure/mappers/dashboard_overview_mapper.dart';

class DashboardRepositoryImpl implements IDashboardRepository {
  DashboardRepositoryImpl({
    required DashboardRemoteDataSource remoteDataSource,
    required DashboardCacheDataSource cacheDataSource,
  }) : _remoteDataSource = remoteDataSource,
       _cacheDataSource = cacheDataSource;

  final DashboardRemoteDataSource _remoteDataSource;
  final DashboardCacheDataSource _cacheDataSource;

  @override
  Future<DashboardOverview> getOverview() async {
    try {
      final cachedOverview = await _cacheDataSource.readOverview();
      if (cachedOverview != null) {
        return DashboardOverviewMapper.fromDto(cachedOverview);
      }

      return refreshOverview();
    } catch (_) {
      throw const DashboardFailure(
        message: 'Unable to load dashboard overview.',
      );
    }
  }

  @override
  Future<DashboardOverview> refreshOverview() async {
    try {
      final remoteOverview = await _remoteDataSource.fetchOverview();
      await _cacheDataSource.saveOverview(remoteOverview);
      return DashboardOverviewMapper.fromDto(remoteOverview);
    } catch (_) {
      throw const DashboardFailure(
        message: 'Unable to refresh dashboard overview.',
      );
    }
  }
}
