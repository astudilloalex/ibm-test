import 'package:accrue_directory/accrue_directory.dart';

class SubscriptionFailure extends Failure {
  const SubscriptionFailure({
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
    return SubscriptionFailure(
      canReload: canReload ?? this.canReload,
      code: code ?? this.code,
      message: message ?? this.message,
      error: error ?? this.error,
      metadata: metadata ?? this.metadata,
      stackTrace: stackTrace ?? this.stackTrace,
    );
  }
}
