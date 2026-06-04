import 'package:equatable/equatable.dart';

class DashboardShortcut extends Equatable {
  const DashboardShortcut({
    required this.id,
    required this.label,
    required this.route,
    this.description,
  });

  final String id;
  final String label;
  final String route;
  final String? description;

  @override
  List<Object?> get props => <Object?>[id, label, route, description];
}
