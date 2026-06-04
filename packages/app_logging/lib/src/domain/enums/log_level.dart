enum LogLevel {
  /// Fine-grained informational events that are most useful to debug an application.
  /// Typically used during development or troubleshooting to diagnose issues by providing detailed internal states.
  debug,

  /// Error events that indicate a failure in the current operation or request.
  /// Typically used to log exceptions, failed operations, and other issues that prevent normal application flow.
  error,

  /// Informational messages that highlight the progress of the application at a coarse-grained level.
  /// Typically used to let the user or developer know that certain steps have been completed successfully.
  info,

  /// More verbose than `info`, generally used for messages intended to be filtered out in normal operation.
  /// Typically used to trace the application flow in extreme detail for deep troubleshooting.
  verbose,

  /// Potentially harmful situations of interest. An event that might lead to future errors or serve as a heads-up to developers.
  /// Typically used to warn about deprecated APIs, usage of scarce resources, or other conditions that, while not errors, warrant attention.
  warning,
}
