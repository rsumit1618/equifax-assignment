import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';
import 'package:equifax_assignment/core/widgets/dropdown_with_other_field.dart';

class ProfileEducationSection extends StatelessWidget {
  final bool isEditing;
  final TextEditingController degreeController;
  final TextEditingController otherDegreeController;
  final TextEditingController institutionController;
  final TextEditingController otherInstitutionController;
  final TextEditingController passYearController;
  final TextEditingController otherPassYearController;
  final VoidCallback? onSelectDegree;
  final VoidCallback? onSelectInstitution;
  final VoidCallback? onSelectPassYear;

  const ProfileEducationSection({
    super.key,
    required this.isEditing,
    required this.degreeController,
    required this.otherDegreeController,
    required this.institutionController,
    required this.otherInstitutionController,
    required this.passYearController,
    required this.otherPassYearController,
    this.onSelectDegree,
    this.onSelectInstitution,
    this.onSelectPassYear,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DropdownWithOtherField(
          label: AppLocalizations.degreeLabel,
          controller: degreeController,
          otherController: otherDegreeController,
          otherLabel: AppLocalizations.specifyDegree,
          isEditing: isEditing,
          onTap: onSelectDegree,
        ),
        const SizedBox(height: 12),
        DropdownWithOtherField(
          label: AppLocalizations.institutionLabel,
          controller: institutionController,
          otherController: otherInstitutionController,
          otherLabel: AppLocalizations.specifyInstitution,
          isEditing: isEditing,
          onTap: onSelectInstitution,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.passYearLabel,
          hint: AppLocalizations.selectPassingYearHint,
          controller: passYearController,
          readOnly: true,
          onTap: isEditing ? onSelectPassYear : null,
          suffixIcon: isEditing ? const Icon(Icons.calendar_month_outlined) : null,
          validator: (val) => (isEditing && (val == null || val.trim().isEmpty))
              ? AppLocalizations.selectPassingYearError
              : null,
        ),
      ],
    );
  }
}
