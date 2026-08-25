import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/utils/single_space_input_formatter.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';

class ProfileAddressSection extends StatelessWidget {
  final bool isEditing;
  final TextEditingController streetController;
  final TextEditingController landmarkController;
  final TextEditingController cityController;
  final TextEditingController stateController;
  final TextEditingController zipController;
  final TextEditingController countryController;

  const ProfileAddressSection({
    super.key,
    required this.isEditing,
    required this.streetController,
    required this.landmarkController,
    required this.cityController,
    required this.stateController,
    required this.zipController,
    required this.countryController,
  });

  @override
  Widget build(BuildContext context) {
    if (countryController.text.isEmpty) {
      countryController.text = 'India';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          label: AppLocalizations.streetLabel,
          controller: streetController,
          readOnly: !isEditing,
          textInputAction: TextInputAction.next,
          inputFormatters: [const SingleSpaceInputFormatter()],
          prefixIcon: const Icon(Icons.home_outlined),
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.landmarkLabel,
          controller: landmarkController,
          readOnly: !isEditing,
          textInputAction: TextInputAction.next,
          inputFormatters: [const SingleSpaceInputFormatter()],
          prefixIcon: const Icon(Icons.location_on_outlined),
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.cityLabel,
          controller: cityController,
          readOnly: !isEditing,
          textInputAction: TextInputAction.next,
          inputFormatters: [const SingleSpaceInputFormatter()],
          prefixIcon: const Icon(Icons.location_city_outlined),
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.stateLabel,
          controller: stateController,
          readOnly: !isEditing,
          textInputAction: TextInputAction.next,
          inputFormatters: [const SingleSpaceInputFormatter()],
          prefixIcon: const Icon(Icons.map_outlined),
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.zipLabel,
          hint: AppLocalizations.zipHint,
          controller: zipController,
          readOnly: !isEditing,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, FilteringTextInputFormatter.deny(RegExp(r'\s'))],
          maxLength: 6,
          prefixIcon: const Icon(Icons.pin_drop_outlined),
          validator: (val) {
            final str = val?.trim() ?? '';
            if (str.isEmpty) return AppLocalizations.zipError;
            if (str.length != 6) return AppLocalizations.zipLengthError;
            return null;
          },
        ),
        const SizedBox(height: 12),
        CustomTextField(
          label: AppLocalizations.countryLabel,
          controller: countryController,
          readOnly: true,
          prefixIcon: const Icon(Icons.public_outlined, color: Colors.grey),
          style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
