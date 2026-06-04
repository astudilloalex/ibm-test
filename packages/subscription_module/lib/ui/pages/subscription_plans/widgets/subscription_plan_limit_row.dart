import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';

class SubscriptionPlanLimitRow extends StatelessWidget {
  const SubscriptionPlanLimitRow({
    super.key,
    required this.icon,
    required this.label,
    required this.limit,
  });

  final IconData icon;
  final String label;
  final double limit;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            _formatLimit(limit, context),
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  String _formatLimit(double limit, BuildContext context) {
    if (limit < 0) return AppLocalizations.of(context)!.unlimited;
    return limit.toStringAsFixed(0);
  }
}
