import 'package:app_logging/src/domain/entities/log_record.dart';
import 'package:app_logging/src/domain/repositories/i_log_repository.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

class CrashlyticsRepository implements ILogRepository {
  const CrashlyticsRepository(this._crashlytics);

  final FirebaseCrashlytics _crashlytics;

  @override
  Future<void> log(LogRecord logRecord) {
    return _crashlytics.recordError(
      logRecord.error,
      logRecord.stackTrace,
      reason: logRecord.message,
    );
  }
}
