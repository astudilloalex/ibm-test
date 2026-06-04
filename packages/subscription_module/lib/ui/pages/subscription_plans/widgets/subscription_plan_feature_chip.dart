import 'package:flutter/material.dart';

class SubscriptionPlanFeatureChip extends StatelessWidget {
  const SubscriptionPlanFeatureChip({
    super.key,
    required this.label,
    required this.enabled,
  });

  final String label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: enabled
            ? Colors.green.withValues(alpha: 0.1)
            : colorScheme.outline.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: enabled
              ? Colors.green.withValues(alpha: 0.3)
              : colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            enabled ? Icons.check_outlined : Icons.close_outlined,
            size: 14,
            color: enabled ? Colors.green : colorScheme.outline,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: enabled ? Colors.green.shade700 : colorScheme.outline,
            ),
          ),
        ],
      ),
    );
  }
}
