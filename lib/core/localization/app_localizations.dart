import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppLocalizations {
  static Map<String, String> _localizedStrings = {};
  const AppLocalizations();
  static AppLocalizations of(BuildContext context) => const AppLocalizations();

  static Future<void> load([String locale = 'en']) async {
    try {
      final jsonString = await rootBundle.loadString('assets/i18n/$locale.json');
      final Map<String, dynamic> jsonMap = json.decode(jsonString);
      _localizedStrings = jsonMap.map((key, value) => MapEntry(key, value.toString()));
    } catch (_) {}
  }

  static String tr(String key, String fallback) => _localizedStrings[key] ?? fallback;

  static String get appTitle => tr('appTitle', 'Equifax Assignment');
  static String get loginTitle => tr('loginTitle', 'Welcome Back'); static String get loginSubtitle => tr('loginSubtitle', 'Please sign in to continue');
  static String get emailLabel => tr('emailLabel', 'Email Address'); static String get passwordLabel => tr('passwordLabel', 'Password');
  static String get loginButton => tr('loginButton', 'Sign In'); static String get registerPrompt => tr('registerPrompt', "Don't have an account? Register");
  static String get registerTitle => tr('registerTitle', 'Registration');

  static String get step1Title => tr('step1Title', 'Personal Information'); static String get step2Title => tr('step2Title', 'Education Details');
  static String get step3Title => tr('step3Title', 'Address Details'); static String get previewTitle => tr('previewTitle', 'Review & Submit');
  static String get stepPersonal => tr('stepPersonal', 'Personal'); static String get stepEducation => tr('stepEducation', 'Education');
  static String get stepAddress => tr('stepAddress', 'Address'); static String get stepReview => tr('stepReview', 'Review');

  static String get firstNameLabel => tr('firstNameLabel', 'First Name'); static String get lastNameLabel => tr('lastNameLabel', 'Last Name');
  static String get firstNameHint => tr('firstNameHint', 'e.g. John'); static String get lastNameHint => tr('lastNameHint', 'e.g. Doe');
  static String get firstNameError => tr('firstNameError', 'Please enter first name'); static String get lastNameError => tr('lastNameError', 'Please enter last name');
  static String get emailError => tr('emailError', 'Please enter a valid email address'); static String get fullNameLabel => tr('fullNameLabel', 'Full Name');
  static String get phoneLabel => tr('phoneLabel', 'Phone Number'); static String get dobLabel => tr('dobLabel', 'Date of Birth');
  static String get dobHint => tr('dobHint', 'Select Date of Birth (e.g. 15 Feb 1995)'); static String get dobError => tr('dobError', 'Please select your date of birth');
  static String get primaryPhoneLabel => tr('primaryPhoneLabel', 'Primary Mobile Number'); static String get primaryPhoneHint => tr('primaryPhoneHint', 'Enter mobile number');
  static String get primaryPhoneError => tr('primaryPhoneError', 'Please enter primary mobile number'); static String get secondaryPhoneLabel => tr('secondaryPhoneLabel', 'Secondary Mobile Number (Optional)');
  static String get secondaryPhoneHint => tr('secondaryPhoneHint', 'Enter mobile number (Optional)');

  static String get degreeLabel => tr('degreeLabel', 'Highest Degree'); static String get institutionLabel => tr('institutionLabel', 'Institution / University');
  static String get passYearLabel => tr('passYearLabel', 'Passing Year'); static String get occupationLabel => tr('occupationLabel', 'Occupation');
  static String get experienceLabel => tr('experienceLabel', 'Years of Experience'); static String get specifyDegree => tr('specifyDegree', 'Specify Education / Degree');
  static String get specifyInstitution => tr('specifyInstitution', 'Specify University / Institution'); static String get selectPassingYearHint => tr('selectPassingYearHint', 'Select passing year');
  static String get selectPassingYearError => tr('selectPassingYearError', 'Please select passing year');

  static String get streetLabel => tr('streetLabel', 'House / Building & Street Address'); static String get streetHint => tr('streetHint', 'e.g. Flat 402, Sunshine Apartments');
  static String get streetError => tr('streetError', 'Please enter street address'); static String get landmarkLabel => tr('landmarkLabel', 'Landmark / Suite / Floor (Optional)');
  static String get landmarkHint => tr('landmarkHint', 'e.g. Near City Park / Opposite Metro Station'); static String get cityLabel => tr('cityLabel', 'City');
  static String get cityHint => tr('cityHint', 'e.g. Bengaluru'); static String get cityError => tr('cityError', 'Please enter city');
  static String get stateLabel => tr('stateLabel', 'State'); static String get stateHint => tr('stateHint', 'e.g. Karnataka');
  static String get stateError => tr('stateError', 'Please enter state'); static String get zipLabel => tr('zipLabel', 'Zip / Postal Code');
  static String get zipHint => tr('zipHint', 'e.g. 560001 (6 digits)'); static String get zipError => tr('zipError', 'Please enter zip / postal code');
  static String get zipLengthError => tr('zipLengthError', 'Zip / Postal code must be exactly 6 digits'); static String get countryLabel => tr('countryLabel', 'Country');
  static String get countryHint => tr('countryHint', 'e.g. India'); static String get countryError => tr('countryError', 'Please enter country');

  static String get next => tr('next', 'Next'); static String get previous => tr('previous', 'Previous'); static String get submit => tr('submit', 'Submit & Register');
  static String get registerButton => tr('registerButton', 'Register'); static String get submitRegistration => tr('submitRegistration', 'Register');
  static String get edit => tr('edit', 'Edit'); static String get notProvided => tr('notProvided', 'Not Provided');
  static String get homeTab => tr('homeTab', 'Home'); static String get profileTab => tr('profileTab', 'Profile'); static String get logout => tr('logout', 'Log Out');
  static String get editProfile => tr('editProfile', 'Edit Profile'); static String get saveChanges => tr('saveChanges', 'Save Changes'); static String get cancel => tr('cancel', 'Cancel');

  static String get empIdOrEmailLabel => tr('empIdOrEmailLabel', 'Emp ID / Login ID or Email'); static String get empIdOrEmailHint => tr('empIdOrEmailHint', 'e.g. EMP-1001 or john.doe@example.com');
  static String get empIdOrEmailError => tr('empIdOrEmailError', 'Please enter Emp ID, Login ID or Email'); static String get invalidCredentialsError => tr('invalidCredentialsError', 'Invalid Login ID or Password');
  static String get setCredentialsTitle => tr('setCredentialsTitle', 'Set Login Credentials'); static String get empIdLabel => tr('empIdLabel', 'Emp ID / Login ID');
  static String get empIdHint => tr('empIdHint', 'e.g. EMP-1001 or john.doe'); static String get empIdHintDetailed => tr('empIdHintDetailed', 'e.g. EMP-1001 or john.doe (Min 4 chars)');
  static String get empIdError => tr('empIdError', 'Please enter Emp ID / Login ID'); static String get passwordLengthHint => tr('passwordLengthHint', 'Enter 8-16 digit/char password');
  static String get passwordHintDetailed => tr('passwordHintDetailed', '8-16 chars (Must contain letters & numbers)'); static String get passwordLengthError => tr('passwordLengthError', 'Password must be 8 to 16 characters');
  static String get passwordAlphanumericError => tr('passwordAlphanumericError', 'Password must be alphanumeric (letters & numbers)'); static String get confirmPasswordLabel => tr('confirmPasswordLabel', 'Confirm Password');
  static String get confirmPasswordHint => tr('confirmPasswordHint', 'Re-enter password'); static String get confirmPasswordHintDetailed => tr('confirmPasswordHintDetailed', 'Re-enter exact password to confirm');
  static String get confirmPasswordEmptyError => tr('confirmPasswordEmptyError', 'Please confirm password'); static String get confirmPasswordMismatchError => tr('confirmPasswordMismatchError', 'Passwords do not match');
  static String get completeRegistration => tr('completeRegistration', 'Register');

  static String get passwordRequirementsTitle => tr('passwordRequirementsTitle', 'Password Requirements'); static String get reqLength => tr('reqLength', '8 to 16 characters in length');
  static String get reqUpper => tr('reqUpper', 'At least 1 uppercase letter (A-Z)'); static String get reqLower => tr('reqLower', 'At least 1 lowercase letter (a-z)');
  static String get reqDigit => tr('reqDigit', 'At least 1 number (0-9)'); static String get reqSpecial => tr('reqSpecial', 'At least 1 special character (@, \$, !, %, etc.)');
  static String get passwordStrengthWeak => tr('passwordStrengthWeak', 'Weak Password'); static String get passwordStrengthMedium => tr('passwordStrengthMedium', 'Medium Password'); static String get passwordStrengthStrong => tr('passwordStrengthStrong', 'Strong Password');

  static String get registrationSuccess => tr('registrationSuccess', 'Registration completed successfully!'); static String get registrationFailed => tr('registrationFailed', 'Registration failed');
  static String get logoutDialogTitle => tr('logoutDialogTitle', 'Logout'); static String get logoutDialogContent => tr('logoutDialogContent', 'Are you sure you want to logout?');

  static String get quickOverview => tr('quickOverview', 'Quick Overview'); static String get education => tr('education', 'Education'); static String get occupation => tr('occupation', 'Occupation');
  static String get completeProfileTitle => tr('completeProfileTitle', 'Complete Your Profile'); static String get completeProfileSubtitle => tr('completeProfileSubtitle', 'View and edit full details in Profile tab');
  static String get welcomeSubtitle => tr('welcomeSubtitle', 'Welcome to your dashboard'); static String get notSet => tr('notSet', 'Not set'); static String get userDefault => tr('userDefault', 'User');

  static String get userProfileTitle => tr('userProfileTitle', 'User Profile'); static String get personalInformation => tr('personalInformation', 'Personal Information');
  static String get educationWorkDetails => tr('educationWorkDetails', 'Education & Work Details'); static String get workCareerDetails => tr('workCareerDetails', 'Work & Career Details');
  static String get addressDetails => tr('addressDetails', 'Address Details'); static String get accountCredentials => tr('accountCredentials', 'Account Login Credentials');

  static String get profileUpdatedSuccess => tr('profileUpdatedSuccess', 'Profile updated successfully!'); static String get profileUpdatedError => tr('profileUpdatedError', 'Failed to update profile');

  static String get editSectionPersonal => tr('editSectionPersonal', 'Edit Personal Details'); static String get editSectionEducation => tr('editSectionEducation', 'Edit Education Details');
  static String get editSectionAddress => tr('editSectionAddress', 'Edit Address Details'); static String get updateSectionPersonal => tr('updateSectionPersonal', 'Update Personal Details');
  static String get updateSectionEducation => tr('updateSectionEducation', 'Update Education Details'); static String get updateSectionAddress => tr('updateSectionAddress', 'Update Address Details');

  static String get selectHighestDegree => tr('selectHighestDegree', 'Select Highest Degree'); static String get selectUniversity => tr('selectUniversity', 'Select University / Institution');
  static String get selectPassingYear => tr('selectPassingYear', 'Select Passing Year'); static String get selectExperience => tr('selectExperience', 'Select Years of Experience');
  static String get selectDob => tr('selectDob', 'Select Date of Birth'); static String get selectDobMinAge => tr('selectDobMinAge', 'Select Date of Birth (Must be at least 18 years old)');
}
