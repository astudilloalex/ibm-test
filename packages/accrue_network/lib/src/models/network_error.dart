sealed class NetworkError implements Exception {
  const NetworkError(this.message, {this.cause});
  final String message;
  final Object? cause;
}

class TimeoutError extends NetworkError {
  const TimeoutError(super.m, {super.cause});
}

class CancelledError extends NetworkError {
  const CancelledError(super.m, {super.cause});
}

class ClientError extends NetworkError {
  const ClientError(super.m, {super.cause, this.status});
  final int? status;
}

class ServerError extends NetworkError {
  const ServerError(super.m, {super.cause, this.status});
  final int? status;
}

class UnknownNetworkError extends NetworkError {
  const UnknownNetworkError(super.m, {super.cause});
}
