import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/widgets/custom_autocomplete_text_field.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';
import 'package:equifax_assignment/core/widgets/dropdown_with_other_field.dart';
import 'package:equifax_assignment/core/widgets/fixed_bottom_action_bar.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';

class EducationScreen extends ConsumerWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regNotifier = ref.watch(registrationControllerProvider.notifier);
    final regState = ref.watch(registrationControllerProvider);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Form(
              key: regNotifier.step2FormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    AppLocalizations.step2Title,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  DropdownWithOtherField(
                    label: AppLocalizations.degreeLabel,
                    controller: regNotifier.degreeController,
                    otherController: regNotifier.otherDegreeController,
                    otherLabel: 'Specify Education / Degree',
                    onTap: () => regNotifier.openEducationDegreePicker(context),
                    validator: (v) => (v == null || !v.isNotNullOrEmpty) ? 'Please select degree' : null,
                  ),
                  const SizedBox(height: 16),
                  DropdownWithOtherField(
                    label: AppLocalizations.institutionLabel,
                    controller: regNotifier.institutionController,
                    otherController: regNotifier.otherInstitutionController,
                    otherLabel: 'Specify University / Institution',
                    onTap: () => regNotifier.openUniversityPicker(context),
                    validator: (v) => (v == null || !v.isNotNullOrEmpty) ? 'Please select university' : null,
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => regNotifier.openPassingYearPicker(context),
                    child: AbsorbPointer(
                      child: CustomTextField(
                        label: AppLocalizations.passYearLabel,
                        hint: 'Select passing year',
                        controller: regNotifier.passYearController,
                        readOnly: true,
                        suffixIcon: const Icon(Icons.calendar_month_outlined),
                        validator: (v) => (v == null || !v.isNotNullOrEmpty) ? 'Please select passing year' : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(AppLocalizations.workCareerDetails, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  CustomAutocompleteTextField(
                    label: AppLocalizations.occupationLabel,
                    controller: regNotifier.occupationController,
                    options: regNotifier.occupations,
                    validator: (val) => (val == null || !val.isNotNullOrEmpty) ? 'Please enter occupation' : null,
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => regNotifier.openExperiencePicker(context),
                    child: AbsorbPointer(
                      child: CustomTextField(
                        label: AppLocalizations.experienceLabel,
                        hint: 'Select work experience',
                        controller: regNotifier.experienceController,
                        readOnly: true,
                        suffixIcon: const Icon(Icons.arrow_drop_down),
                        validator: (val) => (val == null || !val.isNotNullOrEmpty) ? 'Please select experience' : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
        FixedBottomActionBar(
          child: regState.isDirectEditing
              ? CustomButton(
                  text: AppLocalizations.updateSectionEducation,
                  onPressed: () => regNotifier.saveDirectEdit(context),
                )
              : Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: AppLocalizations.previous,
                        isOutlined: true,
                        onPressed: () => regNotifier.previousStep(),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CustomButton(
                        text: AppLocalizations.next,
                        onPressed: regNotifier.onStep2Next,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
