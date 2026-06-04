import 'package:accrue_directory/accrue_directory.dart';
import 'package:auth_module/src/domain/entities/auth_session.dart';
import 'package:auth_module/src/domain/models/sign_up_data.dart';
import 'package:fpdart/fpdart.dart';

abstract class IUserRepository {
  const IUserRepository();

  Future<Either<Failure, AuthSession>> signIn({
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> signUp({required SignUpData signUpData});

  Future<Either<Failure, AuthSession>> refreshToken({
    required String refreshToken,
  });
}
