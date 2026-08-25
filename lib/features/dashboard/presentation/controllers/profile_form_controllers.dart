import 'package:flutter/material.dart';
import 'package:equifax_assignment/features/auth/data/datasources/education_local_data_source.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_entity.dart';
import 'package:equifax_assignment/features/auth/domain/entities/user_profile_sub_entities.dart';

class ProfileFormControllers {
  final formKey = GlobalKey<FormState>();
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController primaryPhoneController = TextEditingController();
  TextEditingController secondaryPhoneController = TextEditingController();
  TextEditingController dobController = TextEditingController();

  TextEditingController degreeController = TextEditingController();
  TextEditingController otherDegreeController = TextEditingController();
  TextEditingController institutionController = TextEditingController();
  TextEditingController otherInstitutionController = TextEditingController();
  TextEditingController passYearController = TextEditingController();
  TextEditingController otherPassYearController = TextEditingController();
  TextEditingController occupationController = TextEditingController();
  TextEditingController experienceController = TextEditingController();

  TextEditingController streetController = TextEditingController();
  TextEditingController landmarkController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController zipController = TextEditingController();
  TextEditingController countryController = TextEditingController(text: 'India');

  static String extractDigits(String rawPhone) {
    var text = rawPhone.trim();
    if (text.startsWith('+91')) {
      text = text.substring(3).trim();
    } else if (text.startsWith('+')) {
      text = text.replaceAll(RegExp(r'^\+[0-9]{1,3}\s*'), '');
    }
    return text.replaceAll(RegExp(r'[^0-9]'), '');
  }

  void init(UserProfileEntity profile, EducationLocalDataSource dataSource) {
    firstNameController = TextEditingController(text: profile.firstName);
    lastNameController = TextEditingController(text: profile.lastName);
    emailController = TextEditingController(text: profile.email);
    primaryPhoneController = TextEditingController(text: extractDigits(profile.primaryPhone));
    secondaryPhoneController = TextEditingController(text: extractDigits(profile.secondaryPhone));
    dobController = TextEditingController(text: profile.dob);

    final isKD = dataSource.getEducationDegrees().contains(profile.highestDegree);
    degreeController = TextEditingController(text: isKD ? profile.highestDegree : (profile.highestDegree.isNotEmpty ? 'Other' : ''));
    otherDegreeController = TextEditingController(text: isKD ? '' : profile.highestDegree);

    final isKI = dataSource.getUniversities().contains(profile.institution);
    institutionController = TextEditingController(text: isKI ? profile.institution : (profile.institution.isNotEmpty ? 'Other' : ''));
    otherInstitutionController = TextEditingController(text: isKI ? '' : profile.institution);

    final isKY = dataSource.getPassingYears().contains(profile.passYear);
    passYearController = TextEditingController(text: isKY ? profile.passYear : (profile.passYear.isNotEmpty ? 'Other' : ''));
    otherPassYearController = TextEditingController(text: isKY ? '' : profile.passYear);

    occupationController = TextEditingController(text: profile.occupation);
    experienceController = TextEditingController(text: profile.experienceYears);
    streetController = TextEditingController(text: profile.streetAddress);
    landmarkController = TextEditingController(text: profile.landmark);
    cityController = TextEditingController(text: profile.city);
    stateController = TextEditingController(text: profile.state);
    zipController = TextEditingController(text: profile.zipCode);
    countryController = TextEditingController(text: profile.country.isNotEmpty ? profile.country : 'India');
  }

  void updateValues(UserProfileEntity profile, EducationLocalDataSource dataSource) => init(profile, dataSource);

  UserProfileEntity toEntity(String gender) {
    final pText = primaryPhoneController.text.trim();
    final sText = secondaryPhoneController.text.trim();
    final dText = degreeController.text.trim();
    final finalDegree = (dText == 'Other') ? otherDegreeController.text.trim() : dText;
    final iText = institutionController.text.trim();
    final finalInstitution = (iText == 'Other') ? otherInstitutionController.text.trim() : iText;
    final yText = passYearController.text.trim();
    final finalYear = (yText == 'Other') ? otherPassYearController.text.trim() : yText;

    return UserProfileEntity(
      personal: PersonalDetailsEntity(
        firstName: firstNameController.text.trim(), lastName: lastNameController.text.trim(),
        email: emailController.text.trim(), gender: gender,
        primaryPhone: pText.isNotEmpty ? '+91 $pText' : '', secondaryPhone: sText.isNotEmpty ? '+91 $sText' : '',
        dob: dobController.text.trim(),
      ),
      education: EducationDetailsEntity(highestDegree: finalDegree, institution: finalInstitution, passYear: finalYear),
      work: WorkDetailsEntity(occupation: occupationController.text.trim(), experienceYears: experienceController.text.trim()),
      address: AddressDetailsEntity(
        streetAddress: streetController.text.trim(), landmark: landmarkController.text.trim(),
        city: cityController.text.trim(), state: stateController.text.trim(),
        zipCode: zipController.text.trim(), country: countryController.text.trim(),
      ),
    );
  }

  void dispose() {
    for (final c in [
      firstNameController, lastNameController, emailController, primaryPhoneController,
      secondaryPhoneController, dobController, degreeController, otherDegreeController,
      institutionController, otherInstitutionController, passYearController, otherPassYearController,
      occupationController, experienceController, streetController, landmarkController,
      cityController, stateController, zipController, countryController,
    ]) {
      c.dispose();
    }
  }
}
