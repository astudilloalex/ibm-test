import 'package:app_logging/src/domain/entities/log_record.dart';

abstract class ILogRepository {
  const ILogRepository();

  Future<void> log(LogRecord logRecord);
}
