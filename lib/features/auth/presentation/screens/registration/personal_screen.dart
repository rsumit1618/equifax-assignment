import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/utils/date_utils.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/core/widgets/fixed_bottom_action_bar.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/widgets/personal_form.dart';

class PersonalScreen extends ConsumerWidget {
  const PersonalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regNotifier = ref.watch(registrationControllerProvider.notifier);
    final regState = ref.watch(registrationControllerProvider);
    final calculatedAge = AppDateUtils.calculateAgeFromFormattedString(regNotifier.dobController.text);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: PersonalForm(
              formKey: regNotifier.step1FormKey,
              firstNameController: regNotifier.firstNameController,
              lastNameController: regNotifier.lastNameController,
              emailController: regNotifier.emailController,
              firstNameFocusNode: regNotifier.firstNameFocusNode,
              lastNameFocusNode: regNotifier.lastNameFocusNode,
              emailFocusNode: regNotifier.emailFocusNode,
              primaryPhoneFocusNode: regNotifier.primaryPhoneFocusNode,
              secondaryPhoneFocusNode: regNotifier.secondaryPhoneFocusNode,
              gender: regState.draftProfile.gender,
              onGenderChanged: regNotifier.setGender,
              primaryPhoneController: regNotifier.primaryPhoneController,
              secondaryPhoneController: regNotifier.secondaryPhoneController,
              dobController: regNotifier.dobController,
              onSelectDob: () => regNotifier.selectDateOfBirth(context),
              calculatedAge: calculatedAge,
            ),
          ),
        ),
        FixedBottomActionBar(
          child: regState.isDirectEditing
              ? CustomButton(
                  text: AppLocalizations.updateSectionPersonal,
                  onPressed: () => regNotifier.saveDirectEdit(context),
                )
              : CustomButton(
                  text: AppLocalizations.next,
                  onPressed: () => regNotifier.onStep1Next(context),
                ),
        ),
      ],
    );
  }
}
