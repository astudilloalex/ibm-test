import 'package:app_logging/src/domain/entities/log_record.dart';
import 'package:app_logging/src/domain/repositories/i_log_repository.dart';

class LocalLogRepository implements ILogRepository {
  const LocalLogRepository();

  @override
  Future<void> log(LogRecord logRecord) {
    // TODO: implement log
    throw UnimplementedError();
  }
}
