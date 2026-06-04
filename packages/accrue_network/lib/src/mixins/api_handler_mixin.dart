import 'package:accrue_directory/accrue_directory.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';

mixin ApiHandlerMixin {
  // This function is a generic function that takes a function that returns a Future<T> as a parameter
  Future<Either<Failure, T>> performApiCall<T>(
    Future<T> Function() apiCall,
  ) async {
    try {
      // 1. Execute the call that you pass
      final result = await apiCall();
      // 2. If it doesn't fail, return Right
      return Right(result);
    } on DioException catch (e) {
      // 3. Centralized error logic Dio
      if (e.response != null) {
        final data = e.response?.data;
        if (data is Map) {
          return Left(
            HttpRepositoryFailure(
              code: data['code']?.toString() ?? 'conflict-error',
              message: e.message ?? 'Connection error',
              metadata: data as Map<String, dynamic>,
            ),
          );
        }
      }

      // Other Dio errors (Timeouts, 500, etc)
      return Left(
        HttpRepositoryFailure(
          code: e.type.toString(),
          message: e.message ?? 'Connection error',
          metadata: {'statusCode': e.response?.statusCode},
        ),
      );
    } catch (e) {
      // 4. Generic errors
      return Left(
        HttpRepositoryFailure(
          code: 'unknown-error',
          message: e.toString(),
          metadata: {},
        ),
      );
    }
  }
}
