import 'package:accrue_directory/src/domain/entities/role.dart';
import 'package:accrue_directory/src/domain/failures/failure.dart';
import 'package:accrue_directory/src/domain/repositories/i_role_repository.dart';
import 'package:accrue_directory/src/infrastructure/mappers/role_mapper.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:fpdart/fpdart.dart';

class HttpRoleRepository with ApiHandlerMixin implements IRoleRepository {
  const HttpRoleRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, List<Role>>> getMyRoles({
    bool includePermissions = true,
  }) {
    return performApiCall<List<Role>>(() async {
      final response = await _client.get<Map<String, dynamic>>(
        '$kUrl/api/v1/role/my-roles?include_permissions=$includePermissions',
      );
      return (response['data'] as List<dynamic>)
          .map((json) => RoleMapper.fromJson(json as Map<String, dynamic>))
          .toList();
    });
  }
}
