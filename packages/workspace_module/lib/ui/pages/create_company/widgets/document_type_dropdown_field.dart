import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_event.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_state.dart';

/// Dropdown field for selecting the document type.
///
/// Reads document types and selection from [CreateCompanyBloc].
class DocumentTypeDropdownField extends StatelessWidget {
  const DocumentTypeDropdownField({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocBuilder<CreateCompanyBloc, CreateCompanyState>(
      buildWhen: (previous, current) =>
          previous.documentTypes != current.documentTypes ||
          previous.selectedDocumentType != current.selectedDocumentType,
      builder: (context, state) {
        return DropdownButtonFormField<PersonDocumentType>(
          initialValue: state.selectedDocumentType,
          isExpanded: true,
          decoration: InputDecoration(
            hintText: l10n.selectLegalType,
            labelText: l10n.documentType,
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
          items: state.documentTypes
              .map(
                (type) => DropdownMenuItem<PersonDocumentType>(
                  value: type,
                  child: Text(type.name),
                ),
              )
              .toList(),
          onChanged: (type) {
            if (type != null) {
              context.read<CreateCompanyBloc>().add(
                DocumentTypeChangedEvent(type),
              );
            }
          },
          validator: (value) {
            if (value == null) {
              return l10n.pleaseSelectADocumentType;
            }
            return null;
          },
        );
      },
    );
  }
}
