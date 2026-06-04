import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';

/// Text field for entering the company identification number.
///
/// Reads the controller from [CreateCompanyBloc].
class IdentificationNumberField extends StatelessWidget {
  const IdentificationNumberField({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final CreateCompanyBloc bloc = context.read<CreateCompanyBloc>();
    return TextFormField(
      controller: bloc.idCardController,
      decoration: InputDecoration(
        hintText: l10n.identificationNumberHint,
        labelText: l10n.identificationNumber,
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
        if (value == null || value.length < 5) {
          return l10n.pleaseEnterAValidIDNumber;
        }
        return null;
      },
    );
  }
}
