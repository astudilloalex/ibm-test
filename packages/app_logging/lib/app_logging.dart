/// This library provides a simple way to log events in the application.
library;

import 'dart:ui';

import 'package:app_logging/src/application/contracts/i_logger.dart';
import 'package:app_logging/src/application/usecases/send_log_usecase.dart';
import 'package:app_logging/src/domain/entities/log_record.dart';
import 'package:app_logging/src/domain/enums/log_level.dart';
import 'package:app_logging/src/domain/repositories/i_log_repository.dart';
import 'package:app_logging/src/infrastructure/repositories/crashlytics_repository.dart';
import 'package:app_logging/src/infrastructure/repositories/local_log_repository.dart';
import 'package:app_logging/src/infrastructure/utils/logger.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';

class AppLogging {
  AppLogging._internal();

  static final AppLogging _instance = AppLogging._internal();

  late final SendLogUsecase _sendLogUsecase;
  bool _initialized = false;

  void _checkInitialized() {
    if (!_initialized) {
      throw StateError(
        'AppLogging has not been initialized. Call AppLogging.I.init(...) first.',
      );
    }
  }

  void init({bool useCrashlytics = false}) {
    if (_initialized) {
      return;
    }
    if (useCrashlytics) {
      FlutterError.onError =
          FirebaseCrashlytics.instance.recordFlutterFatalError;
      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };
    }
    final ILogRepository repository = useCrashlytics
        ? CrashlyticsRepository(FirebaseCrashlytics.instance)
        : const LocalLogRepository();
    const ILogger logger = Logger();
    _sendLogUsecase = SendLogUsecase(
      repository,
      logger: logger,
      useCrashlytics: useCrashlytics,
    );
    _initialized = true;
  }

  Future<void> _emit(
    LogLevel level,
    String message, {
    DateTime? timestamp,
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? metaData,
    String? name,
  }) {
    _checkInitialized();
    final LogRecord record = LogRecord(
      level: level,
      message: message,
      timestamp: timestamp ?? DateTime.now(),
      error: error,
      stackTrace: stackTrace,
      metaData: {...const <String, dynamic>{}, ...?metaData},
    );
    return _sendLogUsecase(record, name: name);
  }

  Future<void> debug(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? metaData,
    String? name,
    DateTime? timestamp,
  }) => _emit(
    LogLevel.debug,
    message,
    error: error,
    stackTrace: stackTrace,
    metaData: metaData,
    name: name,
    timestamp: timestamp,
  );

  Future<void> error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? metaData,
    String? name,
    DateTime? timestamp,
  }) => _emit(
    LogLevel.error,
    message,
    error: error,
    stackTrace: stackTrace,
    metaData: metaData,
    name: name,
    timestamp: timestamp,
  );

  Future<void> info(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? metaData,
    String? name,
    DateTime? timestamp,
  }) => _emit(
    LogLevel.info,
    message,
    error: error,
    stackTrace: stackTrace,
    metaData: metaData,
    name: name,
    timestamp: timestamp,
  );

  Future<void> verbose(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? metaData,
    String? name,
    DateTime? timestamp,
  }) => _emit(
    LogLevel.verbose,
    message,
    error: error,
    stackTrace: stackTrace,
    metaData: metaData,
    name: name,
    timestamp: timestamp,
  );

  Future<void> warning(
    String message, {
    Object? error,
    StackTrace? stackTrace,
    Map<String, dynamic>? metaData,
    String? name,
    DateTime? timestamp,
  }) => _emit(
    LogLevel.warning,
    message,
    error: error,
    stackTrace: stackTrace,
    metaData: metaData,
    name: name,
    timestamp: timestamp,
  );

  /// Singleton instance of [AppLogging].
  static AppLogging get I => _instance;

  /// Returns whether the logger has been initialized.
  bool get isInitialized => _initialized;
}
