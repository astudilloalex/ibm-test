import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpPasswordInput extends StatelessWidget {
  const SignUpPasswordInput({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final SignUpBloc bloc = context.read<SignUpBloc>();
    return BlocSelector<SignUpBloc, SignUpState, bool>(
      selector: (state) => state.visiblePassword,
      builder: (context, visiblePassword) {
        return TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: bloc.passwordController,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context)!.password,
            hintText: AppLocalizations.of(context)!.createAStrongPassword,
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () {
                    _showInfoDialog(context);
                  },
                  icon: const Icon(Icons.info_outline_rounded),
                ),
                IconButton(
                  onPressed: () {
                    bloc.add(const ChangePasswordVisibilitySignUpEvent());
                  },
                  icon: Icon(
                    visiblePassword
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
              ],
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
          keyboardType: TextInputType.visiblePassword,
          obscureText: !visiblePassword,
        );
      },
    );
  }

  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(AppLocalizations.of(context)!.passwordRequirements),
          content: Text(
            '• ${AppLocalizations.of(context)!.minimumXCharacters(8)}\n'
            '• ${AppLocalizations.of(context)!.atLeastOneLowercaseLetter}\n'
            '• ${AppLocalizations.of(context)!.atLeastOneCaptalLetter}\n'
            '• ${AppLocalizations.of(context)!.atLeastOneNumber}\n'
            '• ${AppLocalizations.of(context)!.atLeastOneSymbolX(r'@$!%*?&.')}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                context.pop();
              },
              child: Text(AppLocalizations.of(context)!.understood),
            ),
          ],
        );
      },
    );
  }
}
