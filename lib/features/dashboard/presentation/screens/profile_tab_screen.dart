import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';
import 'package:equifax_assignment/core/utils/date_utils.dart';
import 'package:equifax_assignment/core/widgets/base_screen.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/core/widgets/fixed_bottom_action_bar.dart';
import 'package:equifax_assignment/features/dashboard/presentation/controllers/profile_tab_controller.dart';
import 'package:equifax_assignment/features/dashboard/presentation/widgets/profile_address_section.dart';
import 'package:equifax_assignment/features/dashboard/presentation/widgets/profile_education_section.dart';
import 'package:equifax_assignment/features/dashboard/presentation/widgets/profile_personal_section.dart';
import 'package:equifax_assignment/features/dashboard/presentation/widgets/profile_work_section.dart';

class ProfileTabScreen extends BaseStatelessScreen {
  const ProfileTabScreen({super.key});

  @override
  Color? get backgroundColor => Colors.transparent;

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final profileTabState = ref.watch(profileTabControllerProvider);
    final profileTabNotifier = ref.watch(profileTabControllerProvider.notifier);
    final c = profileTabNotifier.formControllers;

    final calculatedAge = AppDateUtils.calculateAgeFromFormattedString(c.dobController.text);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                ProfilePersonalSection(
                  isEditing: profileTabState.isEditing,
                  firstNameController: c.firstNameController,
                  lastNameController: c.lastNameController,
                  emailController: c.emailController,
                  gender: profileTabState.gender,
                  onGenderChanged: (g) => profileTabNotifier.setGender(g),
                  primaryPhoneController: c.primaryPhoneController,
                  secondaryPhoneController: c.secondaryPhoneController,
                  dobController: c.dobController,
                  onSelectDob: () => profileTabNotifier.selectDateOfBirth(context),
                  calculatedAge: calculatedAge,
                ),
                const SizedBox(height: 16),
                ProfileEducationSection(
                  isEditing: profileTabState.isEditing,
                  degreeController: c.degreeController,
                  otherDegreeController: c.otherDegreeController,
                  institutionController: c.institutionController,
                  otherInstitutionController: c.otherInstitutionController,
                  passYearController: c.passYearController,
                  otherPassYearController: c.otherPassYearController,
                  onSelectDegree: () => profileTabNotifier.openEducationDegreePicker(context),
                  onSelectInstitution: () => profileTabNotifier.openUniversityPicker(context),
                  onSelectPassYear: () => profileTabNotifier.openPassingYearPicker(context),
                ),
                const SizedBox(height: 16),
                ProfileWorkSection(
                  isEditing: profileTabState.isEditing,
                  occupationController: c.occupationController,
                  experienceController: c.experienceController,
                  occupations: profileTabNotifier.occupations,
                  onSelectExperience: () => profileTabNotifier.openExperiencePicker(context),
                ),
                const SizedBox(height: 16),
                ProfileAddressSection(
                  isEditing: profileTabState.isEditing,
                  streetController: c.streetController,
                  landmarkController: c.landmarkController,
                  cityController: c.cityController,
                  stateController: c.stateController,
                  zipController: c.zipController,
                  countryController: c.countryController,
                ),
              ],
            ),
          ),
        ),
        if (profileTabState.isEditing)
          FixedBottomActionBar(
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: AppLocalizations.cancel,
                    isOutlined: true,
                    onPressed: () => profileTabNotifier.toggleEditing(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    text: AppLocalizations.saveChanges,
                    onPressed: () async {
                      final success = await profileTabNotifier.saveProfile(context);
                      if (context.mounted && success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(AppLocalizations.profileUpdatedSuccess),
                            backgroundColor: AppColors.secondary,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
