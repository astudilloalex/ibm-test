import 'package:accrue_directory/accrue_directory.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class IChartOfAccountsRepository {
  Future<Either<Failure, List<ChartOfAccount>>> findAllParents({
    bool? active,
    List<AccountType>? accountTypes,
  });

  Future<Either<Failure, List<ChartOfAccount>>> findByCustomCodeOrName({
    bool active = true,
    int limit = 5,
    required String searchTerm,
    AccountType? accountType,
  });

  Future<Either<Failure, List<ChartOfAccount>>> search({
    int limit = 50,
    String? cursor,
    String? searchTerm,
    bool? active,
    List<AccountType>? accountTypes,
    List<int>? levels,
  });


  Future<Either<Failure, List<ChartOfAccount>>> findChildren({
    required String parentCode,
    bool? active,
  });

  Future<Either<Failure, ChartOfAccount>> toggleActive({
    required String code,
    bool includeChildren = false,
  });

  Future<Either<Failure, ChartOfAccount>> update({
    required String code,
    required String name,
  });

  Future<Either<Failure, ChartOfAccount>> save({
    required String customCode,
    required String name,
    required AccountType type,
    String? parentCustomCode,
  });

  Future<Either<Failure, Unit>> importFromExcel({
    required String filename,
    required List<int> bytes,
  });
}
