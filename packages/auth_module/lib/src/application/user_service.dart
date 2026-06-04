import 'package:accrue_directory/accrue_directory.dart';
import 'package:app_logging/app_logging.dart';
import 'package:auth_module/src/domain/entities/auth_session.dart';
import 'package:auth_module/src/domain/models/sign_up_data.dart';
import 'package:auth_module/src/domain/repositories/i_user_repository.dart';
import 'package:fpdart/fpdart.dart';

class UserService {
  const UserService(this._repository);

  static const String className = 'UserService';
  final IUserRepository _repository;

  Future<Either<Failure, AuthSession>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await _repository.signIn(email: email, password: password);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.thereWasAnErrorSigningIn,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.thereWasAnErrorSigningIn,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, User>> signUp({required SignUpData signUpData}) async {
    try {
      return await _repository.signUp(signUpData: signUpData);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.userCouldNotBeRegistered,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.userCouldNotBeRegistered,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }

  Future<Either<Failure, AuthSession>> refreshToken({
    required String refreshToken,
  }) async {
    try {
      return await _repository.refreshToken(refreshToken: refreshToken);
    } catch (e, stackTrace) {
      AppLogging.I.error(
        DirectoryError.thereWasAnErrorRefreshingToken,
        stackTrace: stackTrace,
        error: e,
        name: className,
      );
      return Left(
        ServiceFailure(
          code: DirectoryError.thereWasAnErrorRefreshingToken,
          error: e,
          message: e.toString(),
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
