import 'package:accrue_directory/src/domain/entities/permission.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_permission_repository.dart';
import 'package:accrue_directory/src/infrastructure/mappers/permission_mapper.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';

class HttpPermissionRepository
    with ApiHandlerMixin
    implements IPermissionRepository {
  const HttpPermissionRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, List<Permission>>> findAll({bool active = true}) {
    return performApiCall<List<Permission>>(() async {
      final Map<String, dynamic> response = await _client
          .get<Map<String, dynamic>>(
            '$kUrl/api/v1/permission/all?active=$active',
          );
      return (response['data'] as List<dynamic>)
          .map(
            (json) => PermissionMapper.fromJson(json as Map<String, dynamic>),
          )
          .toList();
    });
  }
}
