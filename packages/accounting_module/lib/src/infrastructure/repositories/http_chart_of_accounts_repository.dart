import 'package:accounting_module/src/domain/repositories/i_chart_of_accounts_repository.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';

class HttpChartOfAccountsRepository
    with ApiHandlerMixin
    implements IChartOfAccountsRepository {
  const HttpChartOfAccountsRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, List<ChartOfAccount>>> findAllParents({
    bool? active,
    List<AccountType>? accountTypes,
  }) {
    return performApiCall<List<ChartOfAccount>>(() async {
      final Map<String, dynamic> response = await _client
          .get<Map<String, dynamic>>(
            '/api/v1/chart-of-account/all-parents',
            query: <String, dynamic>{
              if (active != null) 'active': active,
              if (accountTypes != null)
                'account_type': accountTypes.map((type) => type.name).join(','),
            },
          );
      return (response['data'] as List<dynamic>)
          .map(
            (json) =>
                ChartOfAccountMapper.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    });
  }

  @override
  Future<Either<Failure, List<ChartOfAccount>>> findByCustomCodeOrName({
    bool active = true,
    int limit = 5,
    required String searchTerm,
    AccountType? accountType,
  }) {
    return performApiCall<List<ChartOfAccount>>(() async {
      final Map<String, dynamic> response = await _client
          .get<Map<String, dynamic>>(
            '/api/v1/chart-of-account/search-by-code-or-name',
            query: <String, dynamic>{
              'active': active,
              'search_term': searchTerm,
              'limit': limit,
              if (accountType != null) 'account_type': accountType.name,
            },
          );
      return (response['data'] as List<dynamic>)
          .map(
            (json) =>
                ChartOfAccountMapper.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    });
  }

  @override
  Future<Either<Failure, List<ChartOfAccount>>> search({
    int limit = 50,
    String? cursor,
    String? searchTerm,
    bool? active,
    List<AccountType>? accountTypes,
    List<int>? levels,
  }) {
    return performApiCall<List<ChartOfAccount>>(() async {
      final Map<String, dynamic> response = await _client
          .get<Map<String, dynamic>>(
            '/api/v1/chart-of-account/search',
            query: <String, dynamic>{
              'limit': limit,
              if (cursor != null) 'cursor': cursor,
              if (searchTerm != null) 'search_term': searchTerm,
              if (active != null) 'active': active,
              if (accountTypes != null && accountTypes.isNotEmpty)
                'account_type': accountTypes.map((t) => t.name).join(','),
              if (levels != null && levels.isNotEmpty)
                'level': levels.join(','),
            },
          );
      return (response['data'] as List<dynamic>)
          .map(
            (json) =>
                ChartOfAccountMapper.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    });
  }

  @override
  Future<Either<Failure, List<ChartOfAccount>>> findChildren({
    required String parentCode,
    bool? active,
  }) {
    return performApiCall<List<ChartOfAccount>>(() async {
      final Map<String, dynamic>
      response = await _client.get<Map<String, dynamic>>(
        '/api/v1/chart-of-account/children/${Uri.encodeComponent(parentCode)}',
        query: <String, dynamic>{if (active != null) 'active': active},
      );
      return (response['data'] as List<dynamic>)
          .map(
            (json) =>
                ChartOfAccountMapper.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    });
  }

  @override
  Future<Either<Failure, ChartOfAccount>> toggleActive({
    required String code,
    bool includeChildren = false,
  }) {
    return performApiCall<ChartOfAccount>(() async {
      final Map<String, dynamic>
      response = await _client.patch<Map<String, dynamic>>(
        '/api/v1/chart-of-account/toggle-active/${Uri.encodeComponent(code)}',
        query: <String, dynamic>{'include_children': includeChildren},
      );
      return ChartOfAccountMapper.fromJson(
        response['data'] as Map<String, dynamic>,
      );
    });
  }

  @override
  Future<Either<Failure, ChartOfAccount>> update({
    required String code,
    required String name,
  }) {
    return performApiCall<ChartOfAccount>(() async {
      final Map<String, dynamic> response = await _client
          .put<Map<String, dynamic>>(
            '/api/v1/chart-of-account/update/${Uri.encodeComponent(code)}',
            data: <String, dynamic>{'name': name},
          );
      return ChartOfAccountMapper.fromJson(
        response['data'] as Map<String, dynamic>,
      );
    });
  }

  @override
  Future<Either<Failure, ChartOfAccount>> save({
    required String customCode,
    required String name,
    required AccountType type,
    String? parentCustomCode,
  }) {
    return performApiCall<ChartOfAccount>(() async {
      final Map<String, dynamic> response = await _client
          .post<Map<String, dynamic>>(
            '/api/v1/chart-of-account/create',
            data: <String, dynamic>{
              'customCode': customCode,
              'name': name,
              'type': type.name,
              'parentCustomCode': parentCustomCode,
            },
          );
      return ChartOfAccountMapper.fromJson(
        response['data'] as Map<String, dynamic>,
      );
    });
  }

  @override
  Future<Either<Failure, Unit>> importFromExcel({
    required String filename,
    required List<int> bytes,
  }) async {
    final Either<Failure, Map<String, dynamic>> responseOrFailure =
        await performApiCall<Map<String, dynamic>>(() async {
      final Map<String, dynamic> response =
          await _client.upload<Map<String, dynamic>>(
            '/api/v1/chart-of-account/import',
            fields: <String, Object>{
              'file': MultipartFile.fromBytes(bytes, filename: filename),
            },
          );
      return response['data'] as Map<String, dynamic>? ?? <String, dynamic>{};
    });

    return responseOrFailure.fold(
      (failure) => Left(failure),
      (data) {
        final int invalid = data['invalid'] as int? ?? 0;
        if (invalid > 0) {
          final int total = data['total'] as int? ?? 0;
          final int valid = data['valid'] as int? ?? 0;
          final dynamic errorsRaw = data['errors'];
          final List<String> errors =
              errorsRaw is List
                  ? errorsRaw.map((e) => e.toString()).toList()
                  : <String>[];
          return Left(
            BulkImportFailure(
              total: total,
              valid: valid,
              invalid: invalid,
              errors: errors,
            ),
          );
        }
        return const Right(unit);
      },
    );
  }
}
