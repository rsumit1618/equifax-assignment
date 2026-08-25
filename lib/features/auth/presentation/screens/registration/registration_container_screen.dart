import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/widgets/app_loader_overlay.dart';
import 'package:equifax_assignment/core/widgets/base_screen.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/screens/registration/address_screen.dart';
import 'package:equifax_assignment/features/auth/presentation/screens/registration/credentials_screen.dart';
import 'package:equifax_assignment/features/auth/presentation/screens/registration/education_screen.dart';
import 'package:equifax_assignment/features/auth/presentation/screens/registration/personal_screen.dart';
import 'package:equifax_assignment/features/auth/presentation/screens/registration/profile_preview_page.dart';
import 'package:equifax_assignment/features/auth/presentation/widgets/step_indicator.dart';

class RegistrationContainerScreen extends BaseStatelessScreen {
  const RegistrationContainerScreen({super.key});

  @override
  PreferredSizeWidget? buildAppBar(BuildContext context, WidgetRef ref) {
    final regState = ref.watch(registrationControllerProvider);
    final regNotifier = ref.read(registrationControllerProvider.notifier);

    String title = AppLocalizations.registerTitle;
    if (regState.isDirectEditing) {
      if (regState.directEditStepIndex == 0) title = AppLocalizations.editSectionPersonal;
      if (regState.directEditStepIndex == 1) title = AppLocalizations.editSectionEducation;
      if (regState.directEditStepIndex == 2) title = AppLocalizations.editSectionAddress;
      if (regState.directEditStepIndex == 3) title = 'Edit Credentials';
    }

    return AppBar(
      centerTitle: true,
      title: Text(title),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          if (regState.isDirectEditing) {
            regNotifier.cancelDirectEdit();
          } else if (regState.currentStep > 0) {
            regNotifier.previousStep();
          } else {
            Navigator.of(context).pop();
          }
        },
      ),
    );
  }

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final regState = ref.watch(registrationControllerProvider);
    final safeIndex = regState.currentStep.clamp(0, 4);

    return AppLoaderOverlay(
      isLoading: regState.isLoading,
      child: Column(
        children: [
          if (!regState.isDirectEditing)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: StepIndicator(
                currentStep: safeIndex,
                totalSteps: 5,
              ),
            ),
          Expanded(
            child: IndexedStack(
              index: safeIndex,
              children: const [
                PersonalScreen(),
                EducationScreen(),
                AddressScreen(),
                CredentialsScreen(),
                ProfilePreviewPage(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
