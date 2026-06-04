import 'package:app_logging/src/domain/enums/log_level.dart';

class LogRecord {
  const LogRecord({
    required this.level,
    required this.message,
    required this.timestamp,
    this.error,
    this.stackTrace,
    this.metaData = const <String, dynamic>{},
  });

  final LogLevel level;
  final String message;
  final DateTime timestamp;
  final dynamic error;
  final StackTrace? stackTrace;
  final Map<String, dynamic> metaData;

  LogRecord copyWith({
    LogLevel? level,
    String? message,
    DateTime? timestamp,
    dynamic error,
    StackTrace? stackTrace,
    Map<String, dynamic>? metaData,
  }) {
    return LogRecord(
      level: level ?? this.level,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
      error: error ?? this.error,
      stackTrace: stackTrace ?? this.stackTrace,
      metaData: metaData ?? this.metaData,
    );
  }
}
