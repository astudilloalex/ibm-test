import 'dart:ui';

import 'package:accrue_core/i18n/generated/app_localizations.dart';
import 'package:accrue_core/ui/theme/app_colors.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_button.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_confirm_password_input.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_country_dropdown.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_display_name_input.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_document_type_dropdown.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_email_input.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_first_name_input.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_id_card_input.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_last_name_input.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_password_input.dart';
import 'package:auth_module/ui/pages/sign_up/widgets/sign_up_terms_checkbox.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCard extends StatelessWidget {
  const SignUpCard({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Container(
          decoration: BoxDecoration(
            color: (isDark ? AppColors.darkBackground : AppColors.white)
                .withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child:  Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: context.read<SignUpBloc>().formKey,
              child:  Column(
                spacing: 24.0,
                children: [
                   Text(
                  AppLocalizations.of(context)!.createAnAccount,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: isDark ? AppColors.white : AppColors.darkJungleGreen,
                  ),
                ),
                  const SignUpCountryDropdown(),
                  const SignUpDocumentTypeDropdown(),
                  const SignUpIdCardInput(),
                  const SignUpFirstNameInput(),
                  const SignUpLastNameInput(),
                  const SignUpEmailInput(),
                  const SignUpPasswordInput(),
                  const SignUpConfirmPasswordInput(),
                  const SignUpDisplayNameInput(),
                  const SignUpTermsCheckbox(),
                  const SignUpButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
