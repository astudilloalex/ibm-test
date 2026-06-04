import 'package:accrue_core/accrue_core.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_bloc.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_event.dart';
import 'package:auth_module/ui/pages/sign_up/bloc/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCountryDropdown extends StatelessWidget {
  const SignUpCountryDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) =>
          previous.countries != current.countries ||
          previous.selectedCountryCode != current.selectedCountryCode,
      builder: (context, state) {
        return DropdownButtonFormField<String?>(
          items: [
            ...state.countries.map(
              (country) => DropdownMenuItem(
                value: country.code,
                child: Text(country.name),
              ),
            ),
          ],
          isExpanded: true,
          decoration: InputDecoration(
            labelText: AppLocalizations.of(context)!.country,
            hintText: AppLocalizations.of(context)!.selectTheCountry,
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
              ChangeSelectedCountrySignUpEvent(code: value),
            );
          },
          initialValue: state.selectedCountryCode,
        );
      },
    );
  }
}
