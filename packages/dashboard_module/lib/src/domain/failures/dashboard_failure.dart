import 'package:equatable/equatable.dart';

class DashboardFailure extends Equatable implements Exception {
  const DashboardFailure({
    required this.message,
    this.code,
  });

  final String message;
  final String? code;

  @override
  List<Object?> get props => <Object?>[message, code];
}
