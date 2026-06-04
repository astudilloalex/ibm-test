import 'package:accrue_core/accrue_core.dart';
import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_event.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_state.dart';

/// Toggle card to select between juridical person (legal entity)
/// and natural person (individual).
///
/// Reads value from and dispatches to [CreateCompanyBloc].
class JuridicalPersonToggle extends StatelessWidget {
  const JuridicalPersonToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return BlocBuilder<CreateCompanyBloc, CreateCompanyState>(
      buildWhen: (previous, current) =>
          previous.isJuridicalPerson != current.isJuridicalPerson,
      builder: (context, state) {
        return Container(
          padding: const EdgeInsets.all(AccrueSpacing.lg),
          decoration: BoxDecoration(
            color: AccrueColors.background,
            borderRadius: BorderRadius.circular(AccrueSpacing.cardRadius),
            border: Border.all(color: AccrueColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          l10n.juridicalPerson,
                          style: AccrueTypography.titleSmall.copyWith(
                            fontWeight: AccrueTypography.semiBold,
                          ),
                        ),
                        const SizedBox(width: AccrueSpacing.xs),
                        const Icon(
                          AccrueIcons.infoOutlined,
                          size: 16.0,
                          color: AccrueColors.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: AccrueSpacing.xs),
                    Text(
                      l10n.juridicalPersonDescription,
                      style: AccrueTypography.bodySmall.copyWith(
                        color: AccrueColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AccrueSpacing.md),
              Switch(
                value: state.isJuridicalPerson,
                onChanged: (value) {
                  context.read<CreateCompanyBloc>().add(
                    JuridicalPersonChangedEvent(value),
                  );
                },
                activeThumbColor: AccrueColors.primary,
              ),
            ],
          ),
        );
      },
    );
  }
}
