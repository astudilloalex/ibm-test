import 'dart:ui';

import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_bloc.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_event.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_state.dart';
import 'package:auth_module/ui/pages/sign_in/widgets/sign_in_email_input.dart';
import 'package:auth_module/ui/pages/sign_in/widgets/sign_in_password_input.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInCard extends StatelessWidget {
  const SignInCard({super.key});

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
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: context.read<SignInBloc>().formKey,
              child: Column(
                spacing: 24.0,
                children: [
                  Text(
                    AppLocalizations.of(context)!.welcomeBack,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? AppColors.white
                          : AppColors.darkJungleGreen,
                    ),
                  ),
                  const SignInEmailInput(),
                  const SignInPasswordInput(),
                  // Show remember me checkbox only on web
                  if (kIsWeb)
                    BlocSelector<SignInBloc, SignInState, bool>(
                      selector: (state) => state.rememberMe,
                      builder: (context, rememberMe) {
                        return CheckboxListTile(
                          value: rememberMe,
                          onChanged: (_) {
                            context.read<SignInBloc>().add(
                              const ToggleRememberMeSignInEvent(),
                            );
                          },
                          title: Text(
                            AppLocalizations.of(context)!.rememberMe,
                            style: TextStyle(
                              color: isDark
                                  ? AppColors.cadetGrey
                                  : AppColors.davysGrey,
                            ),
                          ),
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding: EdgeInsets.zero,
                          activeColor: AppColors.primary,
                        );
                      },
                    ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        context.read<SignInBloc>().add(
                          const SubmitSignInEvent(),
                        );
                      },
                      child: Text(
                        AppLocalizations.of(context)!.login,
                        style: const TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
