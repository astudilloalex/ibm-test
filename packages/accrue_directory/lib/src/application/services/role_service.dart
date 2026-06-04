import 'package:accrue_directory/src/domain/constants/directory_error.dart';
import 'package:accrue_directory/src/domain/entities/role.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_role_repository.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';

class RoleService {
  const RoleService(this._repository);

  final IRoleRepository _repository;

  Future<Either<Failure, List<Role>>> getMyRoles({
    bool includePermissions = true,
  }) async {
    try {
      return await _repository.getMyRoles(
        includePermissions: includePermissions,
      );
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorGettingRoles,
        name: 'Service',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorGettingRoles,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
