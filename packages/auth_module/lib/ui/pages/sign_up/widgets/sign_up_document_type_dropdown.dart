import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpDocumentTypeDropdown extends StatelessWidget {
  const SignUpDocumentTypeDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.documentTypes != current.documentTypes ||
          previous.selectedDocumentTypeCode != current.selectedDocumentTypeCode,
      builder: (context, state) {
        return DropdownButtonFormField<String?>(
          items: [
            ...state.documentTypes.map(
              (documentType) => DropdownMenuItem(
                value: documentType.code,
                child: Text(documentType.name),
              ),
            ),
          ],
          isExpanded: true,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context)!.documentType,
            hintText: AppLocalizations.of(context)!.selectTheDocumentType,
            filled: true,
            fillColor: isDark ? AppColors.mediumJungleGreen : AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
          ),
          onChanged: (value) {
            context.read<SignUpBloc>().add(
              ChangeSelectedDocumentTypeSignUpEvent(code: value),
            );
          },
          initialValue: state.selectedDocumentTypeCode,
        );
      },
    );
  }
}
