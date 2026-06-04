import 'package:app_logging/src/application/contracts/i_logger.dart';
import 'package:app_logging/src/domain/entities/log_record.dart';
import 'package:app_logging/src/domain/enums/log_level.dart';
import 'package:app_logging/src/domain/repositories/i_log_repository.dart';

class SendLogUsecase {
  const SendLogUsecase(
    this._repository, {
    required ILogger logger,
    required bool useCrashlytics,
  }) : _logger = logger,
       _useCrashlytics = useCrashlytics;

  final ILogRepository _repository;
  final ILogger _logger;
  final bool _useCrashlytics;

  Future<void> call(LogRecord record, {String? name}) async {
    _logger.log(
      record.message,
      level: record.level,
      name: name,
      timestamp: record.timestamp,
    );
    if (record.level == LogLevel.error && _useCrashlytics) {
      return _repository.log(record);
    }
  }
}
