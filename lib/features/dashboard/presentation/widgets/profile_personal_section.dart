import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/utils/single_space_input_formatter.dart';
import 'package:equifax_assignment/core/widgets/age_badge_widget.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';
import 'package:equifax_assignment/core/widgets/gender_selection_switch.dart';

class ProfilePersonalSection extends StatelessWidget {
  final bool isEditing;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final TextEditingController emailController;
  final String gender;
  final ValueChanged<String> onGenderChanged;
  final TextEditingController primaryPhoneController;
  final TextEditingController secondaryPhoneController;
  final TextEditingController dobController;
  final VoidCallback onSelectDob;
  final int? calculatedAge;

  const ProfilePersonalSection({
    super.key, required this.isEditing, required this.firstNameController, required this.lastNameController,
    required this.emailController, required this.gender, required this.onGenderChanged,
    required this.primaryPhoneController, required this.secondaryPhoneController, required this.dobController,
    required this.onSelectDob, this.calculatedAge,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          label: AppLocalizations.firstNameLabel, controller: firstNameController, readOnly: !isEditing,
          textCapitalization: TextCapitalization.words, textInputAction: TextInputAction.next, maxLength: 50,
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')), const SingleSpaceInputFormatter()],
          validator: (val) => isEditing ? (val ?? '').validateName(AppLocalizations.firstNameLabel) : null,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.lastNameLabel, controller: lastNameController, readOnly: !isEditing,
          textCapitalization: TextCapitalization.words, textInputAction: TextInputAction.next, maxLength: 50,
          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')), const SingleSpaceInputFormatter()],
          validator: (val) => isEditing ? (val ?? '').validateName(AppLocalizations.lastNameLabel) : null,
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.emailLabel, controller: emailController, readOnly: !isEditing,
          textInputAction: TextInputAction.done, onFieldSubmitted: (_) => FocusScope.of(context).unfocus(), maxLength: 50,
          inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          validator: (val) => isEditing ? (val ?? '').validateEmail() : null,
        ),
        const SizedBox(height: 12),
        GenderSelectionSwitch(gender: gender, readOnly: true, onChanged: onGenderChanged),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.primaryPhoneLabel, hint: AppLocalizations.primaryPhoneHint, controller: primaryPhoneController,
          readOnly: true, keyboardType: TextInputType.number, textInputAction: TextInputAction.next,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          maxLength: 10, prefixIcon: Container(width: 52, alignment: Alignment.center, child: const Text('+91', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54, fontSize: 16))),
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.secondaryPhoneLabel, hint: AppLocalizations.secondaryPhoneHint, controller: secondaryPhoneController,
          readOnly: true, keyboardType: TextInputType.number, textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          maxLength: 10, prefixIcon: Container(width: 52, alignment: Alignment.center, child: const Text('+91', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black54, fontSize: 16))),
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.dobLabel, controller: dobController, readOnly: true,
          onTap: null, suffixIcon: null,
          style: const TextStyle(color: Colors.black87),
        ),
        if (calculatedAge != null) ...[const SizedBox(height: 6), AgeBadgeWidget(age: calculatedAge!)],
      ],
    );
  }
}
