import 'package:accounting_module/src/domain/repositories/i_chart_of_accounts_repository.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';

class ChartOfAccountsService {
  const ChartOfAccountsService(this._repository);

  static const String className = 'ChartOfAccountsService';
  final IChartOfAccountsRepository _repository;

  Future<Either<Failure, List<ChartOfAccount>>> getByCustomCodeOrName({
    bool active = true,
    int limit = 5,
    required String searchTerm,
    AccountType? accountType,
  }) async {
    try {
      return await _repository.findByCustomCodeOrName(
        active: active,
        limit: limit,
        searchTerm: searchTerm,
        accountType: accountType,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsSearchByCustomCodeOrNameError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsSearchByCustomCodeOrNameError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, List<ChartOfAccount>>> search({
    int limit = 50,
    String? cursor,
    String? searchTerm,
    bool? active,
    List<AccountType>? accountTypes,
    List<int>? levels,
  }) async {
    try {
      return await _repository.search(
        limit: limit,
        cursor: cursor,
        searchTerm: searchTerm,
        active: active,
        accountTypes: accountTypes,
        levels: levels,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsSearchError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsSearchError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, List<ChartOfAccount>>> getParentAccounts({
    bool? active,
    List<AccountType>? accountTypes,
  }) async {
    try {
      return await _repository.findAllParents(
        active: active,
        accountTypes: accountTypes,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsParentServiceError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsParentServiceError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, List<ChartOfAccount>>> getChildren({
    required String parentCode,
    bool? active,
  }) async {
    try {
      return await _repository.findChildren(
        parentCode: parentCode,
        active: active,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsChildrenServiceError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsChildrenServiceError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, ChartOfAccount>> toggleActive({
    required String code,
    bool includeChildren = false,
  }) async {
    try {
      return await _repository.toggleActive(
        code: code,
        includeChildren: includeChildren,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsToggleActiveServiceError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsToggleActiveServiceError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, ChartOfAccount>> update({
    required String code,
    required String name,
  }) async {
    try {
      return await _repository.update(code: code, name: name);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsUpdateServiceError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsUpdateServiceError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, ChartOfAccount>> save({
    required String customCode,
    required String name,
    required AccountType type,
    String? parentCustomCode,
  }) async {
    try {
      return await _repository.save(
        customCode: customCode,
        name: name,
        type: type,
        parentCustomCode: parentCustomCode,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsSaveServiceError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsSaveServiceError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, Unit>> importFromExcel({
    required String filename,
    required List<int> bytes,
  }) async {
    try {
      return await _repository.importFromExcel(
        filename: filename,
        bytes: bytes,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.chartOfAccountsImportServiceError,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.chartOfAccountsImportServiceError,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
