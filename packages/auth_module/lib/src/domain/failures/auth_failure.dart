import 'package:accrue_directory/accrue_directory.dart';

class AuthFailure extends Failure {
  const AuthFailure({
    super.canReload = false,
    super.code,
    super.message,
    super.error,
    super.metadata,
    super.stackTrace,
  });

  @override
  Failure copyWith({
    bool? canReload,
    String? code,
    String? message,
    dynamic error,
    Map<String, dynamic>? metadata,
    StackTrace? stackTrace,
  }) {
    return AuthFailure(
      canReload: canReload ?? this.canReload,
      code: code ?? this.code,
      message: message ?? this.message,
      error: error ?? this.error,
      metadata: metadata ?? this.metadata,
      stackTrace: stackTrace ?? this.stackTrace,
    );
  }
}
