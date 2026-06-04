import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';

/// Returns:
/// - `null` if the user cancelled
/// - `true` if confirmed including child accounts
/// - `false` if confirmed without child accounts
final class ToggleActiveAccountDialog {
  const ToggleActiveAccountDialog._();

  static Future<bool?> show(
    BuildContext context, {
    required bool isCurrentlyActive,
    required bool hasChildren,
  }) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final bool willActivate = !isCurrentlyActive;
    final bool canIncludeChildren = willActivate && hasChildren;
    final String title = willActivate
        ? l10n.enableAccount
        : l10n.disableAccount;
    final String message = willActivate
        ? l10n.enableAccountConfirmation
        : l10n.disableAccountConfirmation;
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l10n.cancel),
            ),
            if (canIncludeChildren)
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(l10n.confirm),
              ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(canIncludeChildren),
              child: Text(
                canIncludeChildren ? l10n.includeChildAccounts : l10n.confirm,
              ),
            ),
          ],
        );
      },
    );
  }
}
