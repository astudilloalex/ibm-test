import 'package:accrue_directory/src/domain/constants/directory_error.dart';
import 'package:accrue_directory/src/domain/entities/permission.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_permission_repository.dart';
import 'package:app_logging/app_logging.dart';
import 'package:fpdart/fpdart.dart';

class PermissionService {
  const PermissionService(this._repository);

  final IPermissionRepository _repository;

  Future<Either<Failure, List<Permission>>> findAll({
    bool active = true,
  }) async {
    try {
      return await _repository.findAll(active: active);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.errorGettingPermissions,
        name: 'Service',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.errorGettingPermissions,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
