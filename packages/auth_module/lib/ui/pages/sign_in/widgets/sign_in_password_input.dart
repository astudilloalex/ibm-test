import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_bloc.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_event.dart';
import 'package:auth_module/ui/pages/sign_in/bloc/sign_in_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInPasswordInput extends StatelessWidget {
  const SignInPasswordInput({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final SignInBloc bloc = context.read<SignInBloc>();
    return BlocSelector<SignInBloc, SignInState, bool>(
      selector: (state) => state.visiblePassword,
      builder: (context, visiblePassword) {
        return TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: bloc.passwordController,
          obscureText: !visiblePassword,
          keyboardType: TextInputType.visiblePassword,
          decoration: InputDecoration(
            filled: true,
            labelText: AppLocalizations.of(context)!.password,
            fillColor: isDark ? AppColors.mediumJungleGreen : AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(color: AppColors.primary, width: 2),
            ),
            suffixIcon: IconButton(
              onPressed: () {
                bloc.add(const ToggleVisiblePasswordSignInEvent());
              },
              icon: Icon(
                visiblePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
          validator: (value) {
            if (value == null ||
                !RegExp(
                  r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&.])[A-Za-z\d@$!%*?&.]{8,}$',
                ).hasMatch(value)) {
              return AppLocalizations.of(
                context,
              )!.weakPasswordPleaseChooseAnotherOne;
            }
            return null;
          },
        );
      },
    );
  }
}
