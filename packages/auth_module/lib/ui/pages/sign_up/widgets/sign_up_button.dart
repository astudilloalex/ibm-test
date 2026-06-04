import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpButton extends StatelessWidget {
  const SignUpButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: BlocSelector<SignUpBloc, SignUpState, bool>(
        selector: (state) => state.termsAccepted,
        builder: (context, termsAccepted) {
          return FilledButton(
            onPressed:termsAccepted? () {
              context.read<SignUpBloc>().add(const SubmitSignUpFormEvent());
            }:null,
            child: Text(
              AppLocalizations.of(context)!.createAccount,
              style: const TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
            ),
          );
        }
      ),
    );
  }
}
