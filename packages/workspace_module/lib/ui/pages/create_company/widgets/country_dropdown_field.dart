import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_directory/accrue_directory.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_event.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_state.dart';

/// Dropdown field for selecting the country of operation.
///
/// Reads countries and selection from [CreateCompanyBloc].
class CountryDropdownField extends StatelessWidget {
  const CountryDropdownField({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocBuilder<CreateCompanyBloc, CreateCompanyState>(
      buildWhen: (previous, current) =>
          previous.countries != current.countries ||
          previous.selectedCountry != current.selectedCountry,
      builder: (context, state) {
        return DropdownButtonFormField<Country>(
          initialValue: state.selectedCountry,
          isExpanded: true,
          decoration: InputDecoration(
            hintText: l10n.selectOperationCountry,
            labelText: l10n.country,
            hintStyle: AccrueTypography.bodyMedium.copyWith(
              color: AccrueColors.textTertiary,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AccrueSpacing.inputRadius),
              borderSide: const BorderSide(color: AccrueColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AccrueSpacing.inputRadius),
              borderSide: const BorderSide(color: AccrueColors.border),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AccrueSpacing.inputPadding,
              vertical: AccrueSpacing.inputPadding,
            ),
          ),
          items: state.countries
              .map(
                (country) => DropdownMenuItem<Country>(
                  value: country,
                  child: Text(country.name),
                ),
              )
              .toList(),
          onChanged: (country) {
            if (country != null) {
              context.read<CreateCompanyBloc>().add(
                CountryChangedEvent(country),
              );
            }
          },
          validator: (value) {
            if (value == null) {
              return l10n.pleaseSelectACountry;
            }
            return null;
          },
        );
      },
    );
  }
}
