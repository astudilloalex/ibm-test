import 'package:accrue_directory/src/domain/entities/permission.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:fpdart/fpdart.dart';

abstract class IPermissionRepository {
  const IPermissionRepository();

  Future<Either<Failure, List<Permission>>> findAll({bool active = true});
}
