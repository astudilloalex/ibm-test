abstract class Failure {
  const Failure({
    this.canReload = false,
    this.code = '',
    this.message = '',
    this.error,
    this.metadata = const <String, dynamic>{},
    this.stackTrace,
  });

  final bool canReload;
  final String code;
  final String message;
  final dynamic error;
  final Map<String, dynamic> metadata;
  final StackTrace? stackTrace;

  Failure copyWith({
    bool? canReload,
    String? code,
    String? message,
    dynamic error,
    Map<String, dynamic>? metadata,
    StackTrace? stackTrace,
  });
}

class ServiceFailure extends Failure {
  const ServiceFailure({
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
    return ServiceFailure(
      canReload: canReload ?? this.canReload,
      code: code ?? this.code,
      message: message ?? this.message,
      error: error ?? this.error,
      metadata: metadata ?? this.metadata,
      stackTrace: stackTrace ?? this.stackTrace,
    );
  }
}

class HttpRepositoryFailure extends Failure {
  const HttpRepositoryFailure({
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
    return HttpRepositoryFailure(
      canReload: canReload ?? this.canReload,
      code: code ?? this.code,
      message: message ?? this.message,
      error: error ?? this.error,
      metadata: metadata ?? this.metadata,
      stackTrace: stackTrace ?? this.stackTrace,
    );
  }
}

class BulkImportFailure extends Failure {
  const BulkImportFailure({
    required this.total,
    required this.valid,
    required this.invalid,
    required this.errors,
    super.canReload = false,
    super.code = 'bulk-import-failed',
    super.message,
    super.error,
    super.metadata,
    super.stackTrace,
  });

  final int total;
  final int valid;
  final int invalid;
  final List<String> errors;

  @override
  Failure copyWith({
    int? total,
    int? valid,
    int? invalid,
    List<String>? errors,
    bool? canReload,
    String? code,
    String? message,
    dynamic error,
    Map<String, dynamic>? metadata,
    StackTrace? stackTrace,
  }) {
    return BulkImportFailure(
      total: total ?? this.total,
      valid: valid ?? this.valid,
      invalid: invalid ?? this.invalid,
      errors: errors ?? this.errors,
      canReload: canReload ?? this.canReload,
      code: code ?? this.code,
      message: message ?? this.message,
      error: error ?? this.error,
      metadata: metadata ?? this.metadata,
      stackTrace: stackTrace ?? this.stackTrace,
    );
  }
}
