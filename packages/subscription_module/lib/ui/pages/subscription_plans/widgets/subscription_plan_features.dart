import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';

class SubscriptionPlanFeatures extends StatelessWidget {
  const SubscriptionPlanFeatures({super.key, required this.features});

  final Map<String, dynamic> features;

  @override
  Widget build(BuildContext context) {
    final List<MapEntry<String, dynamic>> entries = features.entries.toList();
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return ListView.separated(
      itemBuilder: (context, index) {
        final String label = _getFeatureLabel(entries[index].key, context);
        final bool isEnabled = _isFeatureEnabled(entries[index].value);
        final String? displayValue = _getDisplayValue(
          entries[index].value,
          context,
        );
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: Row(
            children: [
              Icon(
                isEnabled ? Icons.check_circle : Icons.cancel,
                size: 18,
                color: isEnabled ? Colors.green : colorScheme.outline,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  displayValue != null ? '$label: $displayValue' : label,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: isEnabled
                        ? colorScheme.onSurface
                        : colorScheme.outline,
                  ),
                ),
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) {
        return const Divider(height: 0.0);
      },
      itemCount: entries.length,
    );
  }

  String _getFeatureLabel(String key, BuildContext context) {
    final Map<String, String> labels = {
      'projects': AppLocalizations.of(context)!.projects,
      'whiteLabel': AppLocalizations.of(context)!.whiteLabel,
      'costCenters': AppLocalizations.of(context)!.costCenters,
      'fixedAssets': AppLocalizations.of(context)!.fixedAssets,
      'niifReports': AppLocalizations.of(context)!.niifReports,
      'basicBilling': AppLocalizations.of(context)!.basicBilling,
      'basicReports': AppLocalizations.of(context)!.basicReports,
      'dailyBackups': AppLocalizations.of(context)!.dailyBackups,
      'apiCallLimits': AppLocalizations.of(context)!.apiCallLimits,
      'completeAudit': AppLocalizations.of(context)!.completeAudit,
      'customReports': AppLocalizations.of(context)!.customReports,
      'maxCurrencies': AppLocalizations.of(context)!.maxCurrencies,
      'bankReconciliation': AppLocalizations.of(context)!.bankReconciliation,
      'basicChartAccounts': AppLocalizations.of(context)!.basicChartAccounts,
      'customIntegrations': AppLocalizations.of(context)!.customIntegrations,
      'executiveDashboard': AppLocalizations.of(context)!.executiveDashboard,
      'incomeExpenseRecord': AppLocalizations.of(context)!.incomeExpenseRecord,
      'accountingConsulting': AppLocalizations.of(
        context,
      )!.accountingConsulting,
      'serviceLevelAgreement': AppLocalizations.of(
        context,
      )!.serviceLevelAgreement,
      'basicInventoryManagement': AppLocalizations.of(
        context,
      )!.basicInventoryManagement,
      'advancedInventoryManagement': AppLocalizations.of(
        context,
      )!.advancedInventoryManagement,
    };
    return labels[key] ?? key;
  }

  bool _isFeatureEnabled(dynamic value) {
    if (value is bool) return value;
    if (value is int) return value > 0 || value == -1; // -1 means unlimited
    return false;
  }

  String? _getDisplayValue(dynamic value, BuildContext context) {
    if (value is bool) return null;
    if (value is int) {
      if (value == -1) return AppLocalizations.of(context)!.unlimited;
      if (value == 0) return null;
      return value.toString();
    }
    return value?.toString();
  }
}
