import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/utils/single_space_input_formatter.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';
import 'package:equifax_assignment/core/widgets/fixed_bottom_action_bar.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';

class AddressScreen extends ConsumerWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final regNotifier = ref.watch(registrationControllerProvider.notifier);
    final regState = ref.watch(registrationControllerProvider);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Form(
              key: regNotifier.step3FormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(AppLocalizations.step3Title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  CustomTextField(
                    label: AppLocalizations.streetLabel, hint: AppLocalizations.streetHint, controller: regNotifier.streetController,
                    focusNode: regNotifier.streetFocusNode, textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => regNotifier.landmarkFocusNode.requestFocus(),
                    inputFormatters: [const SingleSpaceInputFormatter()],
                    prefixIcon: const Icon(Icons.home_outlined), validator: (val) => (val == null || val.trim().isEmpty) ? AppLocalizations.streetError : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: AppLocalizations.landmarkLabel, hint: AppLocalizations.landmarkHint, controller: regNotifier.landmarkController,
                    focusNode: regNotifier.landmarkFocusNode, textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => regNotifier.cityFocusNode.requestFocus(),
                    inputFormatters: [const SingleSpaceInputFormatter()],
                    prefixIcon: const Icon(Icons.location_on_outlined),
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: AppLocalizations.cityLabel, hint: AppLocalizations.cityHint, controller: regNotifier.cityController,
                    focusNode: regNotifier.cityFocusNode, textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => regNotifier.stateFocusNode.requestFocus(),
                    inputFormatters: [const SingleSpaceInputFormatter()],
                    prefixIcon: const Icon(Icons.location_city_outlined), validator: (val) => (val == null || val.trim().isEmpty) ? AppLocalizations.cityError : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: AppLocalizations.stateLabel, hint: AppLocalizations.stateHint, controller: regNotifier.stateController,
                    focusNode: regNotifier.stateFocusNode, textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) => regNotifier.zipFocusNode.requestFocus(),
                    inputFormatters: [const SingleSpaceInputFormatter()],
                    prefixIcon: const Icon(Icons.map_outlined), validator: (val) => (val == null || val.trim().isEmpty) ? AppLocalizations.stateError : null,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: AppLocalizations.zipLabel, hint: AppLocalizations.zipHint, controller: regNotifier.zipController,
                    focusNode: regNotifier.zipFocusNode, keyboardType: TextInputType.number, textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) => FocusScope.of(context).unfocus(),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly, FilteringTextInputFormatter.deny(RegExp(r'\s'))], maxLength: 6,
                    prefixIcon: const Icon(Icons.pin_drop_outlined),
                    validator: (val) {
                      final str = val?.trim() ?? '';
                      if (str.isEmpty) return AppLocalizations.zipError;
                      if (str.length != 6) return AppLocalizations.zipLengthError;
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    label: AppLocalizations.countryLabel, hint: AppLocalizations.countryHint, controller: regNotifier.countryController,
                    readOnly: true, prefixIcon: const Icon(Icons.public_outlined, color: Colors.grey),
                    style: const TextStyle(color: Colors.black54, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
        FixedBottomActionBar(
          child: regState.isDirectEditing
              ? CustomButton(
                  text: AppLocalizations.updateSectionAddress,
                  onPressed: () => regNotifier.saveDirectEdit(context),
                )
              : Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        text: AppLocalizations.previous,
                        isOutlined: true,
                        onPressed: () => regNotifier.previousStep(),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CustomButton(
                        text: AppLocalizations.next,
                        onPressed: regNotifier.onStep3Next,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
