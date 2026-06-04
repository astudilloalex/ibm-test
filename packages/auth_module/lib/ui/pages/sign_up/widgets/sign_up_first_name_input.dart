import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpFirstNameInput extends StatelessWidget {
  const SignUpFirstNameInput({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final SignUpBloc bloc = context.read<SignUpBloc>();
    return TextFormField(
      controller: bloc.firstNameController,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        labelText: AppLocalizations.of(context)!.firstName,
        hintText: AppLocalizations.of(context)!.enterYourFirstName,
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
      validator: (value) {
        if (value == null || value.isEmpty) {
          return AppLocalizations.of(context)!.pleaseEnterYourFirstName;
        }
        return null;
      },
      keyboardType: TextInputType.name,
    );
  }
}
