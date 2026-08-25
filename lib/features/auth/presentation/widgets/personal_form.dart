import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/utils/single_space_input_formatter.dart';
import 'package:equifax_assignment/core/widgets/age_badge_widget.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';
import 'package:equifax_assignment/core/widgets/gender_selection_switch.dart';

class PersonalForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final FocusNode firstNameFocusNode;
  final FocusNode lastNameFocusNode;
  final FocusNode emailFocusNode;
  final FocusNode primaryPhoneFocusNode;
  final FocusNode secondaryPhoneFocusNode;
  final String gender;
  final ValueChanged<String> onGenderChanged;
  final TextEditingController primaryPhoneController;
  final TextEditingController secondaryPhoneController;
  final TextEditingController dobController;
  final VoidCallback onSelectDob;
  final int? calculatedAge;

  const PersonalForm({
    super.key, required this.formKey, required this.firstNameController, required this.lastNameController,
    required this.emailController, required this.firstNameFocusNode, required this.lastNameFocusNode,
    required this.emailFocusNode, required this.primaryPhoneFocusNode, required this.secondaryPhoneFocusNode,
    required this.gender, required this.onGenderChanged, required this.primaryPhoneController,
    required this.secondaryPhoneController, required this.dobController, required this.onSelectDob, this.calculatedAge,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(AppLocalizations.step1Title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          CustomTextField(
            label: AppLocalizations.firstNameLabel, hint: AppLocalizations.firstNameHint, controller: firstNameController,
            focusNode: firstNameFocusNode, textCapitalization: TextCapitalization.words, textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) => lastNameFocusNode.requestFocus(), maxLength: 50,
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')), const SingleSpaceInputFormatter()],
            prefixIcon: const Icon(Icons.person_outline), validator: (val) => (val ?? '').validateName(AppLocalizations.firstNameLabel),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            label: AppLocalizations.lastNameLabel, hint: AppLocalizations.lastNameHint, controller: lastNameController,
            focusNode: lastNameFocusNode, textCapitalization: TextCapitalization.words, textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) => emailFocusNode.requestFocus(), maxLength: 50,
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')), const SingleSpaceInputFormatter()],
            prefixIcon: const Icon(Icons.person_outline), validator: (val) => (val ?? '').validateName(AppLocalizations.lastNameLabel),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            label: AppLocalizations.emailLabel, controller: emailController, focusNode: emailFocusNode, keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done, onFieldSubmitted: (_) => FocusScope.of(context).unfocus(), maxLength: 50,
            inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
            prefixIcon: const Icon(Icons.email_outlined), validator: (val) => (val ?? '').validateEmail(),
          ),
          const SizedBox(height: 16),
          GenderSelectionSwitch(gender: gender, onChanged: onGenderChanged),
          const SizedBox(height: 16),
          CustomTextField(
            label: AppLocalizations.dobLabel, hint: AppLocalizations.dobHint, controller: dobController, readOnly: true,
            onTap: onSelectDob, prefixIcon: const Icon(Icons.calendar_today_outlined), suffixIcon: const Icon(Icons.arrow_drop_down),
            validator: (val) => (val == null || val.trim().isEmpty) ? AppLocalizations.dobError : null,
          ),
          if (calculatedAge != null) ...[const SizedBox(height: 8), AgeBadgeWidget(age: calculatedAge!)],
          const SizedBox(height: 16),
          CustomTextField(
            label: AppLocalizations.primaryPhoneLabel, hint: AppLocalizations.primaryPhoneHint, controller: primaryPhoneController,
            focusNode: primaryPhoneFocusNode, keyboardType: TextInputType.number, textInputAction: TextInputAction.next,
            onFieldSubmitted: (_) => secondaryPhoneFocusNode.requestFocus(),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, FilteringTextInputFormatter.deny(RegExp(r'\s'))],
            maxLength: 10, prefixIcon: Container(width: 52, alignment: Alignment.center, child: const Text('+91', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 16))),
            validator: (val) => (val ?? '').validateMobileNumber(AppLocalizations.primaryPhoneLabel, isRequired: true),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            label: AppLocalizations.secondaryPhoneLabel, hint: AppLocalizations.secondaryPhoneHint, controller: secondaryPhoneController,
            focusNode: secondaryPhoneFocusNode, keyboardType: TextInputType.number, textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, FilteringTextInputFormatter.deny(RegExp(r'\s'))],
            maxLength: 10, prefixIcon: Container(width: 52, alignment: Alignment.center, child: const Text('+91', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 16))),
            validator: (val) => (val ?? '').validateMobileNumber(AppLocalizations.secondaryPhoneLabel, isRequired: false),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
