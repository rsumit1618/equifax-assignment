import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/core/widgets/fixed_bottom_action_bar.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/widgets/account_credentials_fields.dart';

class CredentialsScreen extends ConsumerStatefulWidget {
  const CredentialsScreen({super.key});

  @override
  ConsumerState<CredentialsScreen> createState() => _CredentialsScreenState();
}

class _CredentialsScreenState extends ConsumerState<CredentialsScreen> {
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;
  bool _isFormValid = false;

  void _validateForm() {
    final regNotifier = ref.read(registrationControllerProvider.notifier);
    final empId = regNotifier.loginIdController.text.trim();
    final pass = regNotifier.passwordController.text;
    final confirmPass = regNotifier.confirmPasswordController.text;

    final isIdValid = empId.contains('@')
        ? empId.isValidEmail
        : RegExp(r'^[0-9]{6}$').hasMatch(empId);

    final hasLen = pass.length >= 8 && pass.length <= 16;
    final hasUpper = pass.contains(RegExp(r'[A-Z]'));
    final hasLower = pass.contains(RegExp(r'[a-z]'));
    final hasDigit = pass.contains(RegExp(r'[0-9]'));
    final hasSpecial = pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    final isPassValid = hasLen && hasUpper && hasLower && hasDigit && hasSpecial;
    final isMatch = confirmPass.isNotEmpty && confirmPass == pass;

    final valid = isIdValid && isPassValid && isMatch;

    if (valid != _isFormValid) {
      setState(() => _isFormValid = valid);
    }
  }

  void _submitStep() {
    final regNotifier = ref.read(registrationControllerProvider.notifier);
    final regState = ref.read(registrationControllerProvider);
    if (_isFormValid) {
      if (regState.isDirectEditing) {
        regNotifier.saveDirectEdit(context);
      } else {
        regNotifier.onStep4Next();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final regNotifier = ref.watch(registrationControllerProvider.notifier);
    final regState = ref.watch(registrationControllerProvider);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Form(
              key: regNotifier.step4FormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('Set Login Credentials', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  AccountCredentialsFields(
                    empIdController: regNotifier.loginIdController,
                    passwordController: regNotifier.passwordController,
                    confirmPasswordController: regNotifier.confirmPasswordController,
                    empIdFocusNode: regNotifier.loginIdFocusNode,
                    passwordFocusNode: regNotifier.passwordFocusNode,
                    confirmPasswordFocusNode: regNotifier.confirmPasswordFocusNode,
                    isPasswordVisible: _isPasswordVisible,
                    isConfirmPasswordVisible: _isConfirmPasswordVisible,
                    onTogglePasswordVisible: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                    onToggleConfirmPasswordVisible: () => setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible),
                    onChanged: _validateForm,
                    onConfirmSubmitted: _submitStep,
                  ),
                ],
              ),
            ),
          ),
        ),
        FixedBottomActionBar(
          child: regState.isDirectEditing
              ? CustomButton(
                  text: 'Update Credentials',
                  onPressed: _isFormValid ? _submitStep : null,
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
                        onPressed: _isFormValid ? _submitStep : null,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}
