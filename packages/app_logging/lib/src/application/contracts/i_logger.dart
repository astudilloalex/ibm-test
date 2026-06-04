import 'package:app_logging/src/domain/enums/log_level.dart';

/// A utility class for logging messages with different log levels and categories.
///
/// The `Logger` class provides a static method to log messages with color-coded
/// outputs for different log levels. It is designed to be simple and effective
/// for debugging and monitoring application behavior.
abstract class ILogger {
  const ILogger();

  /// Logs a message with a specified log level and name.
  ///
  /// - [message]: The message to log.
  /// - [level]: The log level for the message. Defaults to `LogLevel.info`.
  /// - [name]: An optional identifier for the logger. Defaults to `'AppLogger'`.
  ///
  /// The log level determines the color and prefix used in the log output:
  /// - `LogLevel.debug`: Purple color with the prefix `DEBUG`.
  /// - `LogLevel.error`: Red color with the prefix `ERROR`.
  /// - `LogLevel.info`: Green color with the prefix `INFO`.
  /// - `LogLevel.verbose`: Cyan color with the prefix `VERBOSE`.
  /// - `LogLevel.warning`: Yellow color with the prefix `WARNING`.
  ///
  /// Example usage:
  /// ```dart
  /// Logger.log('This is an info message.');
  /// Logger.log('This is a debug message.', level: LogLevel.debug);
  /// Logger.log('An error occurred!', level: LogLevel.error, name: 'ErrorLogger');
  /// ```
  void log(
    String message, {
    LogLevel level,
    String? name,
    required DateTime timestamp,
  });
}
