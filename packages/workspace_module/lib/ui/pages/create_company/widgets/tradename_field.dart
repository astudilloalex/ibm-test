import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';

/// Text field for entering the company trade name.
///
/// Reads the controller from [CreateCompanyBloc].
class TradenameField extends StatelessWidget {
  const TradenameField({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final CreateCompanyBloc bloc = context.read<CreateCompanyBloc>();
    return TextFormField(
      controller: bloc.tradenameController,
      decoration: InputDecoration(
        hintText: l10n.tradenameHint,
        labelText: l10n.tradename,
        hintStyle: AccrueTypography.bodyMedium.copyWith(
          color: AccrueColors.textTertiary,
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
          return l10n.pleaseEnterAValidTradename;
        }
        return null;
      },
    );
  }
}
