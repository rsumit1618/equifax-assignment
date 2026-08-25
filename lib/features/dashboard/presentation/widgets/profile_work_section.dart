import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/widgets/custom_autocomplete_text_field.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';

class ProfileWorkSection extends StatelessWidget {
  final bool isEditing;
  final TextEditingController occupationController;
  final TextEditingController experienceController;
  final List<String> occupations;
  final VoidCallback? onSelectExperience;

  const ProfileWorkSection({
    super.key,
    required this.isEditing,
    required this.occupationController,
    required this.experienceController,
    required this.occupations,
    this.onSelectExperience,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomAutocompleteTextField(
          label: AppLocalizations.occupationLabel,
          controller: occupationController,
          options: occupations,
          readOnly: !isEditing,
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: isEditing ? onSelectExperience : null,
          child: AbsorbPointer(
            absorbing: isEditing,
            child: CustomTextField(
              label: AppLocalizations.experienceLabel,
              controller: experienceController,
              readOnly: !isEditing,
              suffixIcon: isEditing ? const Icon(Icons.arrow_drop_down) : null,
            ),
          ),
        ),
      ],
    );
  }
}
