import 'package:accrue_core/i18n/generated/app_localizations.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> showImportErrorsDialogOrSheet(
  BuildContext context,
  BulkImportFailure failure,
) {
  final bool isMobile = MediaQuery.sizeOf(context).width < 600;

  if (isMobile) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _ImportErrorsList(failure: failure, isMobile: true),
    );
  }

  return showDialog(
    context: context,
    builder: (context) => Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500, maxHeight: 600),
        child: _ImportErrorsList(failure: failure, isMobile: false),
      ),
    ),
  );
}

class _ImportErrorsList extends StatelessWidget {
  const _ImportErrorsList({required this.failure, required this.isMobile});

  final BulkImportFailure failure;
  final bool isMobile;

  @override
  Widget build(BuildContext context) {
    final ThemeData appTheme = Theme.of(context);
    final TextTheme textTheme = appTheme.textTheme;

    return Padding(
      padding: EdgeInsets.only(
        top: 24,
        left: 24,
        right: 24,
        bottom: isMobile ? MediaQuery.viewInsetsOf(context).bottom + 24 : 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.importFinishedWithErrors,
                  style: textTheme.titleLarge,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(
              context,
            )!.successfullyImportedXFailedY(failure.valid, failure.invalid),
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: failure.errors.join('\n')));
            },
            icon: const Icon(Icons.copy),
            label: Text(AppLocalizations.of(context)!.copyErrorsToClipboard),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: appTheme.colorScheme.outlineVariant),
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: failure.errors.length,
                itemBuilder: (context, index) {
                  final String error = failure.errors[index];
                  return ListTile(
                    dense: true,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    leading: Icon(
                      Icons.error_outline,
                      color: appTheme.colorScheme.error,
                      size: 20,
                    ),
                    title: Text(error, style: textTheme.bodyMedium),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
