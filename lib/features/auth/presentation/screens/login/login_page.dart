import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:equifax_assignment/core/constants/route_paths.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';
import 'package:equifax_assignment/core/widgets/base_screen.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/auth_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/login_form_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/controllers/registration_controller.dart';
import 'package:equifax_assignment/features/auth/presentation/widgets/auth_header_widget.dart';

class LoginPage extends BaseStatelessScreen {
  const LoginPage({super.key});

  @override
  Widget buildBody(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    final loginFormState = ref.watch(loginFormControllerProvider);
    final loginFormNotifier = ref.watch(loginFormControllerProvider.notifier);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!authState.isLoggedIn && (loginFormNotifier.emailController.text.isNotEmpty || loginFormNotifier.passwordController.text.isNotEmpty)) {
        loginFormNotifier.reset();
      }
    });

    void onLogin() async {
      FocusManager.instance.primaryFocus?.unfocus();
      if (loginFormNotifier.formKey.currentState?.validate() ?? false) {
        final success = await ref.read(authControllerProvider.notifier).login(
              loginFormNotifier.emailController.text.trim(),
              loginFormNotifier.passwordController.text.trim(),
            );
        if (success && context.mounted) {
          context.go(RoutePaths.dashboard);
        } else if (context.mounted) {
          final error = ref.read(authControllerProvider).errorMessage ?? AppLocalizations.invalidCredentialsError;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.white),
                  const SizedBox(width: 10),
                  Expanded(child: Text(error, style: const TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
              backgroundColor: AppColors.error,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      }
    }

    return Center(
      child: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 20, offset: const Offset(0, 10))]),
              child: Padding(
                padding: const EdgeInsets.all(28.0),
                child: Form(
                  key: loginFormNotifier.formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AuthHeaderWidget(title: AppLocalizations.loginTitle, subtitle: AppLocalizations.loginSubtitle),
                      const SizedBox(height: 32),
                      CustomTextField(
                        label: AppLocalizations.empIdOrEmailLabel, hint: AppLocalizations.empIdOrEmailHint, controller: loginFormNotifier.emailController,
                        focusNode: loginFormNotifier.emailFocusNode, keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) => loginFormNotifier.passwordFocusNode.requestFocus(),
                        inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
                        prefixIcon: const Icon(Icons.person_outline), validator: (val) => (val ?? '').validateLoginIdOrEmail(),
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        label: AppLocalizations.passwordLabel, controller: loginFormNotifier.passwordController, focusNode: loginFormNotifier.passwordFocusNode,
                        obscureText: loginFormState.obscurePassword, textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) { if (loginFormState.isFormValid && !authState.isLoading) onLogin(); },
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(icon: Icon(loginFormState.obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined), onPressed: loginFormNotifier.togglePasswordVisibility),
                        validator: (val) => (val == null || val.trim().length < 6) ? AppLocalizations.passwordLengthError : null,
                      ),
                      const SizedBox(height: 28),
                      CustomButton(text: AppLocalizations.loginButton, isLoading: authState.isLoading, onPressed: (loginFormState.isFormValid && !authState.isLoading) ? onLogin : null),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Don't have an account? ", style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                          GestureDetector(
                            onTap: () {
                              ref.read(registrationControllerProvider.notifier).resetRegistration();
                              context.push(RoutePaths.registrationContainer);
                            },
                            child: const Text('Register', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('v1.0.3', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.textSecondary)),
          ],
        ),
      ),
    );
  }
}
