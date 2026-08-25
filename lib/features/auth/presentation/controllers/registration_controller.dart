import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/utils/date_utils.dart';
import 'package:equifax_assignment/core/widgets/searchable_dropdown_sheet.dart';
import 'package:equifax_assignment/core/widgets/year_picker_dialog.dart';
import 'package:equifax_assignment/features/auth/data/datasources/education_local_data_source.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/auth_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_form_controllers.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_state.dart';

class RegistrationController extends Notifier<RegistrationState> {
  final formControllers = RegistrationFormControllers();
  final _educationDataSource = EducationLocalDataSource();

  GlobalKey<FormState> get step1FormKey => formControllers.step1FormKey;
  GlobalKey<FormState> get step2FormKey => formControllers.step2FormKey;
  GlobalKey<FormState> get step3FormKey => formControllers.step3FormKey;
  GlobalKey<FormState> get step4FormKey => formControllers.step4FormKey;

  TextEditingController get firstNameController => formControllers.firstNameController; TextEditingController get lastNameController => formControllers.lastNameController; TextEditingController get emailController => formControllers.emailController;
  TextEditingController get primaryPhoneController => formControllers.primaryPhoneController; TextEditingController get secondaryPhoneController => formControllers.secondaryPhoneController; TextEditingController get dobController => formControllers.dobController;

  FocusNode get firstNameFocusNode => formControllers.firstNameFocusNode; FocusNode get lastNameFocusNode => formControllers.lastNameFocusNode; FocusNode get emailFocusNode => formControllers.emailFocusNode;
  FocusNode get primaryPhoneFocusNode => formControllers.primaryPhoneFocusNode; FocusNode get secondaryPhoneFocusNode => formControllers.secondaryPhoneFocusNode;

  TextEditingController get degreeController => formControllers.degreeController; TextEditingController get otherDegreeController => formControllers.otherDegreeController; TextEditingController get institutionController => formControllers.institutionController;
  TextEditingController get otherInstitutionController => formControllers.otherInstitutionController; TextEditingController get passYearController => formControllers.passYearController; TextEditingController get otherPassYearController => formControllers.otherPassYearController;
  TextEditingController get occupationController => formControllers.occupationController; TextEditingController get experienceController => formControllers.experienceController; TextEditingController get streetController => formControllers.streetController;
  TextEditingController get landmarkController => formControllers.landmarkController; TextEditingController get cityController => formControllers.cityController; TextEditingController get stateController => formControllers.stateController;
  TextEditingController get zipController => formControllers.zipController; TextEditingController get countryController => formControllers.countryController;

  FocusNode get degreeFocusNode => formControllers.degreeFocusNode; FocusNode get occupationFocusNode => formControllers.occupationFocusNode;
  FocusNode get streetFocusNode => formControllers.streetFocusNode; FocusNode get landmarkFocusNode => formControllers.landmarkFocusNode; FocusNode get cityFocusNode => formControllers.cityFocusNode;
  FocusNode get stateFocusNode => formControllers.stateFocusNode; FocusNode get zipFocusNode => formControllers.zipFocusNode; FocusNode get countryFocusNode => formControllers.countryFocusNode;

  TextEditingController get loginIdController => formControllers.loginIdController; TextEditingController get passwordController => formControllers.passwordController; TextEditingController get confirmPasswordController => formControllers.confirmPasswordController;
  FocusNode get loginIdFocusNode => formControllers.loginIdFocusNode; FocusNode get passwordFocusNode => formControllers.passwordFocusNode; FocusNode get confirmPasswordFocusNode => formControllers.confirmPasswordFocusNode;

  List<String> get educationDegrees => _educationDataSource.getEducationDegrees(); List<String> get universities => _educationDataSource.getUniversities();
  List<String> get passingYears => _educationDataSource.getPassingYears(); List<String> get experienceYears => _educationDataSource.getExperienceYears(); List<String> get occupations => _educationDataSource.getOccupations();

  @override
  RegistrationState build() {
    ref.onDispose(() => formControllers.dispose());
    Future.delayed(const Duration(milliseconds: 300), () => firstNameFocusNode.requestFocus());
    return RegistrationState(currentStep: 0, draftProfile: UserProfileEntity.empty());
  }

  void resetRegistration() {
    state = RegistrationState(currentStep: 0, draftProfile: UserProfileEntity.empty());
    firstNameController.clear(); lastNameController.clear(); emailController.clear();
    primaryPhoneController.clear(); secondaryPhoneController.clear(); dobController.clear();
    degreeController.clear(); otherDegreeController.clear(); institutionController.clear();
    otherInstitutionController.clear(); passYearController.clear(); otherPassYearController.clear();
    occupationController.clear(); experienceController.clear(); streetController.clear();
    landmarkController.clear(); cityController.clear(); stateController.clear();
    zipController.clear(); countryController.text = 'India';
    loginIdController.clear(); passwordController.clear(); confirmPasswordController.clear();
  }

  void openEducationDegreePicker(BuildContext context) => SearchableDropdownSheet.show(
      context: context, title: 'Select Highest Degree', items: educationDegrees, itemLeadingIcon: Icons.school_outlined,
      onSelected: (s) { degreeController.text = s; if (s != 'Other') otherDegreeController.clear(); state = state.copyWith(draftProfile: state.draftProfile.copyWith(highestDegree: s)); });

  void openUniversityPicker(BuildContext context) => SearchableDropdownSheet.show(
      context: context, title: 'Select University / Institution', items: universities, itemLeadingIcon: Icons.account_balance_outlined,
      onSelected: (s) { institutionController.text = s; if (s != 'Other') otherInstitutionController.clear(); state = state.copyWith(draftProfile: state.draftProfile.copyWith(institution: s)); });

  Future<void> openPassingYearPicker(BuildContext context) async {
    final year = await YearPickerDialog.show(context, passYearController.text);
    if (year != null) { passYearController.text = year; state = state.copyWith(draftProfile: state.draftProfile.copyWith(passYear: year)); }
  }

  void openExperiencePicker(BuildContext context) => SearchableDropdownSheet.show(
      context: context, title: 'Select Years of Experience', items: experienceYears, showSearch: false,
      onSelected: (s) { experienceController.text = s; state = state.copyWith(draftProfile: state.draftProfile.copyWith(experienceYears: s)); });

  void setGender(String gender) => state = state.copyWith(draftProfile: state.draftProfile.copyWith(gender: gender));

  Future<void> selectDateOfBirth(BuildContext context) async {
    final firstDate = AppDateUtils.minAllowedBirthDate, lastDate = AppDateUtils.maxAllowedBirthDate, parsed = AppDateUtils.parseDate(dobController.text);
    final initialToUse = (parsed != null && parsed.isAfter(firstDate) && parsed.isBefore(lastDate.add(const Duration(days: 1)))) ? parsed : lastDate;
    final picked = await showDatePicker(context: context, initialDate: initialToUse, firstDate: firstDate, lastDate: lastDate, helpText: 'Select Date of Birth');
    if (picked != null) { dobController.text = AppDateUtils.formatDisplayDate(picked); state = state.copyWith(draftProfile: state.draftProfile.copyWith(dob: dobController.text)); }
  }

  void _showGenderWarning(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Row(children: [Icon(Icons.warning_amber_rounded, color: Colors.white), SizedBox(width: 10), Expanded(child: Text('Please select gender to continue', style: TextStyle(fontWeight: FontWeight.bold)))]), backgroundColor: Colors.orange, behavior: SnackBarBehavior.floating, duration: Duration(seconds: 3)));
  }

  Future<bool> _updateStep1(BuildContext context, int nextStep) async {
    if (!(step1FormKey.currentState?.validate() ?? false)) return false;
    if (state.draftProfile.gender.isEmpty) { _showGenderWarning(context); return false; }
    FocusManager.instance.primaryFocus?.unfocus(); state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 500));
    final pText = primaryPhoneController.text.trim(), sText = secondaryPhoneController.text.trim();
    state = state.copyWith(isLoading: false, draftProfile: state.draftProfile.copyWith(firstName: firstNameController.text.trim(), lastName: lastNameController.text.trim(), email: emailController.text.trim(), primaryPhone: pText.isNotEmpty ? '+91 $pText' : '', secondaryPhone: sText.isNotEmpty ? '+91 $sText' : '', dob: dobController.text.trim()), currentStep: nextStep, directEditStepIndex: null);
    return true;
  }

  Future<bool> _updateStep2(int nextStep) async {
    if (!(step2FormKey.currentState?.validate() ?? false)) return false;
    FocusManager.instance.primaryFocus?.unfocus(); state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 500));
    final dText = degreeController.text.trim(), iText = institutionController.text.trim(), yText = passYearController.text.trim();
    state = state.copyWith(isLoading: false, draftProfile: state.draftProfile.copyWith(highestDegree: (dText == 'Other') ? otherDegreeController.text.trim() : dText, institution: (iText == 'Other') ? otherInstitutionController.text.trim() : iText, passYear: (yText == 'Other') ? otherPassYearController.text.trim() : yText, occupation: occupationController.text.trim(), experienceYears: experienceController.text.trim()), currentStep: nextStep, directEditStepIndex: null);
    if (nextStep == 2) Future.delayed(const Duration(milliseconds: 100), () => streetFocusNode.requestFocus());
    return true;
  }

  Future<bool> _updateStep3(int nextStep) async {
    if (!(step3FormKey.currentState?.validate() ?? false)) return false;
    FocusManager.instance.primaryFocus?.unfocus(); state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 500));
    state = state.copyWith(isLoading: false, draftProfile: state.draftProfile.copyWith(streetAddress: streetController.text.trim(), landmark: landmarkController.text.trim(), city: cityController.text.trim(), state: stateController.text.trim(), zipCode: zipController.text.trim(), country: countryController.text.trim()), currentStep: nextStep, directEditStepIndex: null);
    if (nextStep == 3) Future.delayed(const Duration(milliseconds: 100), () => loginIdFocusNode.requestFocus());
    return true;
  }

  Future<bool> _updateStep4(int nextStep) async {
    if (!(step4FormKey.currentState?.validate() ?? false)) return false;
    FocusManager.instance.primaryFocus?.unfocus(); state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 500));
    state = state.copyWith(isLoading: false, draftProfile: state.draftProfile.copyWith(loginId: loginIdController.text.trim(), password: passwordController.text.trim()), currentStep: nextStep, directEditStepIndex: null);
    return true;
  }

  Future<void> onStep1Next(BuildContext context) => _updateStep1(context, 1);
  Future<void> onStep2Next() => _updateStep2(2);
  Future<void> onStep3Next() => _updateStep3(3);
  Future<void> onStep4Next() => _updateStep4(4);
  void startDirectEdit(int stepIndex) => state = state.copyWith(currentStep: stepIndex, directEditStepIndex: stepIndex);
  void cancelDirectEdit() => state = state.copyWith(currentStep: 4, directEditStepIndex: null);
  Future<bool> saveDirectEdit(BuildContext context) => (state.directEditStepIndex == 0) ? _updateStep1(context, 4) : (state.directEditStepIndex == 1) ? _updateStep2(4) : (state.directEditStepIndex == 2) ? _updateStep3(4) : (state.directEditStepIndex == 3) ? _updateStep4(4) : Future.value(false);
  void previousStep() { FocusManager.instance.primaryFocus?.unfocus(); if (state.currentStep > 0) state = state.copyWith(currentStep: state.currentStep - 1); }

  Future<bool> submitRegistration() async {
    FocusManager.instance.primaryFocus?.unfocus();
    state = state.copyWith(isLoading: true, errorMessage: null);
    final result = await ref.read(authRepositoryProvider).register(state.draftProfile);
    return result.fold((failure) { state = state.copyWith(isLoading: false, errorMessage: failure.message); return false; }, (success) {
      ref.read(authControllerProvider.notifier).updateUserProfile(state.draftProfile);
      resetRegistration();
      return true;
    });
  }
}

final registrationControllerProvider = NotifierProvider<RegistrationController, RegistrationState>(RegistrationController.new);
