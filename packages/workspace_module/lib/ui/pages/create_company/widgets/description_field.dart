import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';

/// Multi-line text field for entering an optional company description.
///
/// Reads the controller from [CreateCompanyBloc].
class DescriptionField extends StatelessWidget {
  const DescriptionField({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final CreateCompanyBloc bloc = context.read<CreateCompanyBloc>();
    return TextFormField(
      controller: bloc.descriptionController,
      maxLines: 4,
      maxLength: 255,
      decoration: InputDecoration(
        labelText: l10n.descriptionOptional,
        hintText: l10n.descriptionHint,
        hintMaxLines: 3,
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
        contentPadding: const EdgeInsets.all(AccrueSpacing.inputPadding),
      ),
    );
  }
}
