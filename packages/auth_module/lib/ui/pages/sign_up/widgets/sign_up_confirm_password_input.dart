import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpConfirmPasswordInput extends StatelessWidget {
  const SignUpConfirmPasswordInput({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final SignUpBloc bloc = context.read<SignUpBloc>();
    return BlocSelector<SignUpBloc, SignUpState, bool>(
      selector: (state) => state.visiblePassword,
      builder: (context, visiblePassword) {
        return TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: bloc.confirmPasswordController,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context)!.confirmPassword,
            hintText: AppLocalizations.of(context)!.repeatPassword,
            suffixIcon: IconButton(
              onPressed: () {
                bloc.add(const ChangePasswordVisibilitySignUpEvent());
              },
              icon: Icon(
                visiblePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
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
            if (bloc.passwordController.text != value) {
              return AppLocalizations.of(context)!.passwordsDoNotMatch;
            }
            return null;
          },
          keyboardType: TextInputType.visiblePassword,
          obscureText: !visiblePassword,
        );
      },
    );
  }
}
