import 'package:flutter/material.dart';

class RegistrationFormControllers {
  final step1FormKey = GlobalKey<FormState>();
  final step2FormKey = GlobalKey<FormState>();
  final step3FormKey = GlobalKey<FormState>();
  final step4FormKey = GlobalKey<FormState>();
  final previewFormKey = GlobalKey<FormState>();

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final primaryPhoneController = TextEditingController();
  final secondaryPhoneController = TextEditingController();
  final dobController = TextEditingController();

  final firstNameFocusNode = FocusNode();
  final lastNameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final primaryPhoneFocusNode = FocusNode();
  final secondaryPhoneFocusNode = FocusNode();

  final degreeController = TextEditingController();
  final otherDegreeController = TextEditingController();
  final institutionController = TextEditingController();
  final otherInstitutionController = TextEditingController();
  final passYearController = TextEditingController();
  final otherPassYearController = TextEditingController();
  final occupationController = TextEditingController();
  final experienceController = TextEditingController();

  final degreeFocusNode = FocusNode();
  final occupationFocusNode = FocusNode();

  final streetController = TextEditingController();
  final landmarkController = TextEditingController();
  final cityController = TextEditingController();
  final stateController = TextEditingController();
  final zipController = TextEditingController();
  final countryController = TextEditingController(text: 'India');

  final streetFocusNode = FocusNode();
  final landmarkFocusNode = FocusNode();
  final cityFocusNode = FocusNode();
  final stateFocusNode = FocusNode();
  final zipFocusNode = FocusNode();
  final countryFocusNode = FocusNode();

  final loginIdController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final loginIdFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final confirmPasswordFocusNode = FocusNode();

  void dispose() {
    for (final f in [
      firstNameFocusNode, lastNameFocusNode, emailFocusNode, primaryPhoneFocusNode, secondaryPhoneFocusNode,
      degreeFocusNode, occupationFocusNode, streetFocusNode, landmarkFocusNode, cityFocusNode, stateFocusNode, zipFocusNode, countryFocusNode,
      loginIdFocusNode, passwordFocusNode, confirmPasswordFocusNode,
    ]) {
      f.dispose();
    }
    for (final c in [
      firstNameController, lastNameController, emailController, primaryPhoneController,
      secondaryPhoneController, dobController, degreeController, otherDegreeController,
      institutionController, otherInstitutionController, passYearController, otherPassYearController,
      occupationController, experienceController, streetController, landmarkController,
      cityController, stateController, zipController, countryController,
      loginIdController, passwordController, confirmPasswordController,
    ]) {
      c.dispose();
    }
  }
}
