import 'package:dashboard_module/src/application/mappers/dashboard_view_model_mapper.dart';
import 'package:dashboard_module/src/domain/entities/dashboard_overview.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.overview,
  });

  final DashboardOverview overview;

  @override
  Widget build(BuildContext context) {
    final title = DashboardViewModelMapper.resolveTitle(overview);
    final subtitle = DashboardViewModelMapper.resolveSubtitle(overview);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(title, style: Theme.of(context).textTheme.headlineMedium),
        if (subtitle != null) ...<Widget>[
          const SizedBox(height: 8),
          Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ],
    );
  }
}
