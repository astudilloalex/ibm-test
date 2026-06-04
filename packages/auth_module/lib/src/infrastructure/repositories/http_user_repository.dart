import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_network/accrue_network.dart';
import 'package:auth_module/src/domain/entities/auth_session.dart';
import 'package:auth_module/src/domain/models/sign_up_data.dart';
import 'package:auth_module/src/domain/repositories/i_user_repository.dart';
import 'package:auth_module/src/infrastructure/mappers/auth_session_mapper.dart';
import 'package:fpdart/fpdart.dart';

class HttpUserRepository with ApiHandlerMixin implements IUserRepository {
  const HttpUserRepository(this._client);

  final HttpClient _client;

  @override
  Future<Either<Failure, AuthSession>> signIn({
    required String email,
    required String password,
  }) {
    return performApiCall<AuthSession>(() async {
      final Map<String, dynamic> response = await _client
          .post<Map<String, dynamic>>(
            '/api/v1/user/sign-in',
            data: <String, dynamic>{'email': email, 'password': password},
          );
      return AuthSessionMapper.fromJson(
        response['data'] as Map<String, dynamic>,
      );
    });
  }

  @override
  Future<Either<Failure, User>> signUp({required SignUpData signUpData}) {
    return performApiCall<User>(() async {
      final Map<String, dynamic> response = await _client
          .post<Map<String, dynamic>>(
            '/api/v1/user/sign-up',
            data: <String, dynamic>{
              'documentTypeId': signUpData.documentTypeId,
              'idCard': signUpData.idCard,
              'email': signUpData.email,
              'firstName': signUpData.firstName,
              'lastName': signUpData.lastName,
              'password': signUpData.password,
              if (signUpData.displayName != null)
                'displayName': signUpData.displayName,
            },
          );
      return UserMapper.fromJson(response['data'] as Map<String, dynamic>);
    });
  }

  @override
  Future<Either<Failure, AuthSession>> refreshToken({
    required String refreshToken,
  }) {
    return performApiCall<AuthSession>(() async {
      final Map<String, dynamic> response = await _client
          .post<Map<String, dynamic>>(
            '/api/v1/user/refresh-token',
            data: <String, dynamic>{'refreshToken': refreshToken},
          );
      return AuthSessionMapper.fromJson(
        response['data'] as Map<String, dynamic>,
      );
    });
  }
}
