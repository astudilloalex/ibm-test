import 'package:accrue_directory/src/domain/entities/role.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class IRoleRepository {
  const IRoleRepository();

  Future<Either<Failure, List<Role>>> getMyRoles({
    bool includePermissions = true,
  });
}
