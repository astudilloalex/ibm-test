import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_event.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_state.dart';

/// Date picker field for selecting the company start date.
///
/// Reads the selected date from [CreateCompanyBloc].
class StartDateField extends StatelessWidget {
  const StartDateField({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocBuilder<CreateCompanyBloc, CreateCompanyState>(
      buildWhen: (previous, current) =>
          previous.selectedDate != current.selectedDate,
      builder: (context, state) {
        return InkWell(
          onTap: () => _selectDate(context, state.selectedDate),
          borderRadius: BorderRadius.circular(AccrueSpacing.inputRadius),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.startDateOptional,
              prefixIcon: const Icon(
                AccrueIcons.calendar,
                color: AccrueColors.textTertiary,
                size: 20.0,
              ),
              suffixIcon: const Icon(
                AccrueIcons.calendar,
                color: AccrueColors.textTertiary,
                size: 20.0,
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
            child: Text(
              state.selectedDate != null
                  ? '${state.selectedDate!.month.toString().padLeft(2, '0')}/${state.selectedDate!.day.toString().padLeft(2, '0')}/${state.selectedDate!.year}'
                  : 'mm/dd/yyyy',
              style: AccrueTypography.bodyMedium.copyWith(
                color: state.selectedDate != null
                    ? AccrueColors.textPrimary
                    : AccrueColors.textTertiary,
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _selectDate(BuildContext context, DateTime? currentDate) async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: currentDate ?? now,
      firstDate: DateTime(2000),
      lastDate: now,
    );
    if (picked != null && context.mounted) {
      context.read<CreateCompanyBloc>().add(DateChangedEvent(picked));
    }
  }
}
