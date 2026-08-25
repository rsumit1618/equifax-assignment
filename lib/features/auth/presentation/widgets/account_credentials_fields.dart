import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';
import 'package:equifax_assignment/features/auth/presentation/widgets/password_strength_meter.dart';

class AccountCredentialsFields extends StatelessWidget {
  final TextEditingController empIdController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final FocusNode? empIdFocusNode;
  final FocusNode? passwordFocusNode;
  final FocusNode? confirmPasswordFocusNode;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final VoidCallback onTogglePasswordVisible;
  final VoidCallback onToggleConfirmPasswordVisible;
  final VoidCallback onChanged;
  final VoidCallback? onConfirmSubmitted;

  const AccountCredentialsFields({
    super.key,
    required this.empIdController,
    required this.passwordController,
    required this.confirmPasswordController,
    this.empIdFocusNode,
    this.passwordFocusNode,
    this.confirmPasswordFocusNode,
    required this.isPasswordVisible,
    required this.isConfirmPasswordVisible,
    required this.onTogglePasswordVisible,
    required this.onToggleConfirmPasswordVisible,
    required this.onChanged,
    this.onConfirmSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomTextField(
          label: AppLocalizations.empIdLabel,
          hint: '6-digit ID or Email',
          controller: empIdController,
          focusNode: empIdFocusNode,
          textInputAction: TextInputAction.next,
          onFieldSubmitted: (_) => passwordFocusNode?.requestFocus(),
          prefixIcon: const Icon(Icons.badge_outlined),
          onChanged: (_) => onChanged(),
          validator: (v) {
            final str = v?.trim() ?? '';
            if (str.isEmpty) return 'Please enter 6-digit User ID or Email';
            if (str.contains('@')) {
              if (!str.isValidEmail) return 'Please enter a valid email address';
            } else {
              if (!RegExp(r'^[0-9]{6}$').hasMatch(str)) {
                return 'User ID must be strictly 6 numeric digits';
              }
            }
            return null;
          },
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.passwordLabel,
          hint: 'Password',
          controller: passwordController,
          focusNode: passwordFocusNode,
          obscureText: !isPasswordVisible,
          textInputAction: TextInputAction.next,
          onFieldSubmitted: (_) => confirmPasswordFocusNode?.requestFocus(),
          maxLength: 16,
          prefixIcon: const Icon(Icons.lock_outline),
          onChanged: (_) => onChanged(),
          suffixIcon: IconButton(
            icon: Icon(isPasswordVisible ? Icons.visibility_off : Icons.visibility),
            onPressed: onTogglePasswordVisible,
          ),
          validator: (v) {
            final str = v?.trim() ?? '';
            if (str.length < 8 || str.length > 16) return AppLocalizations.passwordLengthError;
            if (!str.contains(RegExp(r'[a-zA-Z]')) || !str.contains(RegExp(r'[0-9]'))) {
              return AppLocalizations.passwordAlphanumericError;
            }
            return null;
          },
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.confirmPasswordLabel,
          hint: 'Confirm Password',
          controller: confirmPasswordController,
          focusNode: confirmPasswordFocusNode,
          obscureText: !isConfirmPasswordVisible,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => onConfirmSubmitted?.call(),
          maxLength: 16,
          prefixIcon: const Icon(Icons.lock_reset_outlined),
          onChanged: (_) => onChanged(),
          suffixIcon: IconButton(
            icon: Icon(isConfirmPasswordVisible ? Icons.visibility_off : Icons.visibility),
            onPressed: onToggleConfirmPasswordVisible,
          ),
          validator: (v) {
            final str = v ?? '';
            if (str.isEmpty) return AppLocalizations.confirmPasswordEmptyError;
            if (str != passwordController.text) return AppLocalizations.confirmPasswordMismatchError;
            return null;
          },
        ),
        PasswordStrengthMeter(password: passwordController.text),
      ],
    );
  }
}
