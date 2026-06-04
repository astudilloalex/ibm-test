import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:flutter/gestures.dart' show TapGestureRecognizer;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpTermsCheckbox extends StatelessWidget {
  const SignUpTermsCheckbox({super.key});

  @override
  Widget build(BuildContext context) {
    final SignUpBloc bloc = context.read<SignUpBloc>();
    return BlocSelector<SignUpBloc, SignUpState, bool>(
      selector: (state) => state.termsAccepted,
      builder: (context, termsAccepted) {
        return CheckboxListTile.adaptive(
          value: termsAccepted,
          onChanged: (value) {
            bloc.add(AcceptTermsSignUpEvent(accepted: value ?? false));
          },
          controlAffinity: ListTileControlAffinity.leading,
          title: Text.rich(
            TextSpan(
              text: '${AppLocalizations.of(context)!.iAgreeToThe} ',
              children: [
                TextSpan(
                  text: AppLocalizations.of(context)!.termmsAndConditions,
                  style: const TextStyle(decoration: TextDecoration.underline),
                  recognizer: TapGestureRecognizer()..onTap = () {},
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
