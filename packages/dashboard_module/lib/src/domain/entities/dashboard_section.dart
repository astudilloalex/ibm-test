import 'package:equatable/equatable.dart';

class DashboardSection extends Equatable {
  const DashboardSection({
    required this.id,
    required this.title,
    required this.type,
    this.description,
  });

  final String id;
  final String title;
  final DashboardSectionType type;
  final String? description;

  @override
  List<Object?> get props => <Object?>[id, title, type, description];
}

enum DashboardSectionType { metrics, alerts, shortcuts, custom }
