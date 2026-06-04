import 'package:accrue_core/accrue_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class WhatsAppContactDialog extends StatelessWidget {
  const WhatsAppContactDialog({
    super.key,
    required this.planName,
    this.whatsappNumber = '+593987980568',
    this.message,
  });

  final String planName;
  final String whatsappNumber;

  /// Optional message to send. If null, a default localized message will be used.
  final String? message;

  /// Shows the WhatsApp contact dialog
  static Future<void> show(
    BuildContext context,
    String planName, {
    String? message,
  }) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return WhatsAppContactDialog(planName: planName, message: message);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Row(
        children: [
          const Icon(Icons.chat, color: AppColors.primary, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              AppLocalizations.of(context)!.contactUs,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context)!.toSubscribeToPlanContactUs(planName),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.phone, color: AppColors.primary, size: 20),
                const SizedBox(width: 8),
                SelectableText(
                  whatsappNumber,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _copyNumber(context),
                  icon: const Icon(Icons.copy, size: 18),
                  label: Text(AppLocalizations.of(context)!.copyNumber),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    side: const BorderSide(color: AppColors.primary),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _openWhatsApp(context),
                  icon: const Icon(Icons.open_in_new, size: 18),
                  label: Text(AppLocalizations.of(context)!.openWhatsApp),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(AppLocalizations.of(context)!.close),
        ),
      ],
    );
  }

  void _copyNumber(BuildContext context) {
    Clipboard.setData(ClipboardData(text: whatsappNumber));
    AppTopSnackBar.success(
      context,
      message: AppLocalizations.of(context)!.numberCopiedToClipboard,
    );
  }

  Future<void> _openWhatsApp(BuildContext context) async {
    // Remove any non-numeric characters except + for the URL
    final cleanNumber = whatsappNumber.replaceAll(RegExp(r'[^\d+]'), '');
    // Use provided message or default localized message
    final whatsappMessage =
        message ??
        AppLocalizations.of(context)!.whatsappDefaultMessage(planName);
    final encodedMessage = Uri.encodeComponent(whatsappMessage);
    final whatsappUrl = Uri.parse(
      'https://wa.me/$cleanNumber?text=$encodedMessage',
    );

    try {
      final canLaunch = await canLaunchUrl(whatsappUrl);
      if (canLaunch) {
        await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          AppTopSnackBar.error(
            context,
            message: AppLocalizations.of(context)!.couldNotOpenWhatsApp,
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        AppTopSnackBar.error(
          context,
          message: AppLocalizations.of(context)!.couldNotOpenWhatsApp,
        );
      }
    }
  }
}
