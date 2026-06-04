import 'package:accrue_ui/accrue_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/bloc/create_company_bloc.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/country_dropdown_field.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/description_field.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/document_type_dropdown_field.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/identification_number_field.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/juridical_person_toggle.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/social_reason_field.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/start_date_field.dart';
import 'package:workspace_module/ui/pages/create_company/widgets/tradename_field.dart';

/// Composite form widget that composes all create company form fields.
///
/// Uses [AccrueResponsiveBuilder] to adapt layout:
/// - Mobile: single column
/// - Tablet/Desktop: two-column grid where appropriate
///
/// Each child widget reads its own state from [CreateCompanyBloc].
class CreateCompanyForm extends StatelessWidget {
  const CreateCompanyForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context.read<CreateCompanyBloc>().formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: AccrueResponsiveBuilder(
        mobile: (_) => const _MobileForm(),
        tablet: (_) => const _TabletForm(),
      ),
    );
  }
}

/// Mobile layout — single column of form fields.
class _MobileForm extends StatelessWidget {
  const _MobileForm();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: AccrueSpacing.elevationSm,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AccrueSpacing.cardRadius),
      ),
      child: const Padding(
        padding: EdgeInsets.all(AccrueSpacing.sectionPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CountryDropdownField(),
            SizedBox(height: AccrueSpacing.lg),
            DocumentTypeDropdownField(),
            SizedBox(height: AccrueSpacing.lg),
            IdentificationNumberField(),
            SizedBox(height: AccrueSpacing.lg),
            TradenameField(),
            SizedBox(height: AccrueSpacing.lg),
            SocialReasonField(),
            SizedBox(height: AccrueSpacing.lg),
            StartDateField(),
            SizedBox(height: AccrueSpacing.xxl),
            JuridicalPersonToggle(),
            SizedBox(height: AccrueSpacing.lg),
            DescriptionField(),
          ],
        ),
      ),
    );
  }
}

/// Tablet/Desktop layout — two-column grid for paired fields.
class _TabletForm extends StatelessWidget {
  const _TabletForm();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: AccrueSpacing.elevationSm,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AccrueSpacing.cardRadius),
      ),
      child: const Padding(
        padding: EdgeInsets.all(AccrueSpacing.sectionPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row 1: Country + Document Type
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: CountryDropdownField()),
                SizedBox(width: AccrueSpacing.lg),
                Expanded(child: DocumentTypeDropdownField()),
              ],
            ),
            SizedBox(height: AccrueSpacing.lg),
            // Row 2: ID Number + Tradename
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: IdentificationNumberField()),
                SizedBox(width: AccrueSpacing.lg),
                Expanded(child: TradenameField()),
              ],
            ),
            SizedBox(height: AccrueSpacing.lg),
            // Row 3: Social Reason + Start Date
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: SocialReasonField()),
                SizedBox(width: AccrueSpacing.lg),
                Expanded(child: StartDateField()),
              ],
            ),
            SizedBox(height: AccrueSpacing.xxl),
            // Juridical Person Toggle
            JuridicalPersonToggle(),
            SizedBox(height: AccrueSpacing.lg),
            // Description
            DescriptionField(),
          ],
        ),
      ),
    );
  }
}
