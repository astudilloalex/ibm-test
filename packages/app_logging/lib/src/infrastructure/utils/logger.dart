import 'dart:developer' as developer;

import 'package:app_logging/src/application/contracts/i_logger.dart';
import 'package:app_logging/src/domain/enums/log_level.dart';

class Logger implements ILogger {
  const Logger();

  @override
  void log(
    String message, {
    LogLevel level = LogLevel.info,
    String? name,
    required DateTime timestamp,
  }) {
    final formattedTime = '[${timestamp.toIso8601String()}]';
    final logName = name ?? 'AppLogger';

    switch (level) {
      case LogLevel.debug:
        developer.log(
          '\x1B[90m$formattedTime\x1B[0m \x1B[35mDEBUG: $message\x1B[0m',
          name: '\x1B[35m$logName\x1B[0m',
        );
      case LogLevel.error:
        developer.log(
          '\x1B[90m$formattedTime\x1B[0m \x1B[31mERROR: $message\x1B[0m',
          name: '\x1B[31m$logName\x1B[0m',
        );
      case LogLevel.info:
        developer.log(
          '\x1B[90m$formattedTime\x1B[0m \x1B[32mINFO: $message\x1B[0m',
          name: '\x1B[32m$logName\x1B[0m',
        );
      case LogLevel.verbose:
        developer.log(
          '\x1B[90m$formattedTime\x1B[0m \x1B[36mVERBOSE: $message\x1B[0m',
          name: '\x1B[36m$logName\x1B[0m',
        );
      case LogLevel.warning:
        developer.log(
          '\x1B[90m$formattedTime\x1B[0m \x1B[33mWARNING: $message\x1B[0m',
          name: '\x1B[33m$logName\x1B[0m',
        );
    }
  }
}
