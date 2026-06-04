import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';

/// Text field for entering the company legal name (razón social).
///
/// Reads the controller from [CreateCompanyBloc].
class SocialReasonField extends StatelessWidget {
  const SocialReasonField({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final CreateCompanyBloc bloc = context.read<CreateCompanyBloc>();
    return TextFormField(
      controller: bloc.socialReasonController,
      decoration: InputDecoration(
        labelText: l10n.socialReason,
        hintText: l10n.socialReasonHint,
        hintStyle: AccrueTypography.bodyMedium.copyWith(
          color: AccrueColors.textTertiary,
        ),
        prefixIcon: const Icon(
          AccrueIcons.invoices,
          color: AccrueColors.textTertiary,
          size: 20.0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AccrueSpacing.inputRadius),
          borderSide: const BorderSide(color: AccrueColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AccrueSpacing.inputRadius),
          borderSide: const BorderSide(color: AccrueColors.border),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AccrueSpacing.inputPadding,
          vertical: AccrueSpacing.inputPadding,
        ),
      ),
      validator: (value) {
        if (value == null || value.length < 3) {
          return l10n.pleaseEnterAValidSocialReason;
        }
        return null;
      },
    );
  }
}
