import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/utils/date_utils.dart';
import 'package:equifax_assignment/core/widgets/searchable_dropdown_sheet.dart';
import 'package:equifax_assignment/core/widgets/year_picker_dialog.dart';
import 'package:equifax_assignment/features/auth/data/datasources/education_local_data_source.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/auth_controller.dart';
import 'package:equifax_assignment/features/dashboard/presentation/controllers/profile_form_controllers.dart';

class ProfileTabState {
  final bool isEditing;
  final String gender;

  const ProfileTabState({this.isEditing = false, this.gender = ''});

  ProfileTabState copyWith({bool? isEditing, String? gender}) {
    return ProfileTabState(
      isEditing: isEditing ?? this.isEditing,
      gender: gender ?? this.gender,
    );
  }
}

class ProfileTabController extends Notifier<ProfileTabState> {
  final formControllers = ProfileFormControllers();
  final _educationDataSource = EducationLocalDataSource();

  @override
  ProfileTabState build() {
    final user = ref.watch(authControllerProvider.select((s) => s.userProfile)) ?? UserProfileEntity.empty();
    formControllers.init(user, _educationDataSource);
    ref.onDispose(() => formControllers.dispose());

    return ProfileTabState(
      isEditing: false,
      gender: user.gender,
    );
  }

  void openEducationDegreePicker(BuildContext context) {
    if (!state.isEditing) return;
    SearchableDropdownSheet.show(
      context: context, title: AppLocalizations.selectHighestDegree, items: _educationDataSource.getEducationDegrees(), itemLeadingIcon: Icons.school_outlined,
      onSelected: (selected) {
        formControllers.degreeController.text = selected;
        if (selected != 'Other') formControllers.otherDegreeController.clear();
        state = state.copyWith();
      },
    );
  }

  void openUniversityPicker(BuildContext context) {
    if (!state.isEditing) return;
    SearchableDropdownSheet.show(
      context: context, title: AppLocalizations.selectUniversity, items: _educationDataSource.getUniversities(), itemLeadingIcon: Icons.account_balance_outlined,
      onSelected: (selected) {
        formControllers.institutionController.text = selected;
        if (selected != 'Other') formControllers.otherInstitutionController.clear();
        state = state.copyWith();
      },
    );
  }

  List<String> get occupations => _educationDataSource.getOccupations();

  Future<void> openPassingYearPicker(BuildContext context) async {
    if (!state.isEditing) return;
    final year = await YearPickerDialog.show(context, formControllers.passYearController.text);
    if (year != null) {
      formControllers.passYearController.text = year;
      state = state.copyWith();
    }
  }

  void openExperiencePicker(BuildContext context) {
    if (!state.isEditing) return;
    SearchableDropdownSheet.show(
      context: context, title: AppLocalizations.selectExperience, items: _educationDataSource.getExperienceYears(), showSearch: false,
      onSelected: (selected) {
        formControllers.experienceController.text = selected;
        state = state.copyWith();
      },
    );
  }

  void notifyListenersState() => state = state.copyWith();

  void toggleEditing() {
    final nextEditing = !state.isEditing;
    if (!nextEditing) {
      final user = ref.read(authControllerProvider).userProfile ?? UserProfileEntity.empty();
      formControllers.updateValues(user, _educationDataSource);
      state = state.copyWith(isEditing: false, gender: user.gender);
    } else {
      state = state.copyWith(isEditing: true);
    }
  }

  void setGender(String gender) => state = state.copyWith(gender: gender);

  Future<void> selectDateOfBirth(BuildContext context) async {
    if (!state.isEditing) return;
    final firstDate = AppDateUtils.minAllowedBirthDate, lastDate = AppDateUtils.maxAllowedBirthDate;
    final parsed = AppDateUtils.parseDate(formControllers.dobController.text);
    final initialToUse = (parsed != null && parsed.isAfter(firstDate) && parsed.isBefore(lastDate.add(const Duration(days: 1)))) ? parsed : lastDate;

    final picked = await showDatePicker(
      context: context, initialDate: initialToUse, firstDate: firstDate, lastDate: lastDate, helpText: AppLocalizations.selectDobMinAge,
    );
    if (picked != null) formControllers.dobController.text = AppDateUtils.formatDisplayDate(picked);
  }

  Future<bool> saveProfile(BuildContext context) async {
    final isFormValid = formControllers.formKey.currentState?.validate() ?? false;
    if (!isFormValid) return false;

    if (state.gender.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.white),
              SizedBox(width: 10),
              Expanded(child: Text('Please select gender to continue', style: TextStyle(fontWeight: FontWeight.bold))),
            ],
          ),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 3),
        ),
      );
      return false;
    }

    final updated = formControllers.toEntity(state.gender);
    final success = await ref.read(authControllerProvider.notifier).updateUserProfile(updated);
    if (success) {
      state = state.copyWith(isEditing: false);
      return true;
    }
    return false;
  }
}

final profileTabControllerProvider = NotifierProvider<ProfileTabController, ProfileTabState>(ProfileTabController.new);
