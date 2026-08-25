import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';

class LoginFormState {
  final bool obscurePassword;
  final bool isFormValid;

  const LoginFormState({
    this.obscurePassword = true,
    this.isFormValid = false,
  });

  LoginFormState copyWith({bool? obscurePassword, bool? isFormValid}) {
    return LoginFormState(
      obscurePassword: obscurePassword ?? this.obscurePassword,
      isFormValid: isFormValid ?? this.isFormValid,
    );
  }
}

class LoginFormController extends Notifier<LoginFormState> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final FocusNode emailFocusNode;
  late final FocusNode passwordFocusNode;

  @override
  LoginFormState build() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    emailFocusNode = FocusNode();
    passwordFocusNode = FocusNode();

    emailController.addListener(_onInputChanged);
    passwordController.addListener(_onInputChanged);

    ref.onDispose(() {
      emailController.removeListener(_onInputChanged);
      passwordController.removeListener(_onInputChanged);
      emailController.dispose();
      passwordController.dispose();
      emailFocusNode.dispose();
      passwordFocusNode.dispose();
    });

    return const LoginFormState();
  }

  void reset() {
    emailController.clear();
    passwordController.clear();
    state = const LoginFormState(obscurePassword: true, isFormValid: false);
  }

  void _onInputChanged() {
    final idText = emailController.text.trim();
    final passText = passwordController.text.trim();

    bool isIdValid = false;
    final isNumeric = RegExp(r'^[0-9]+$').hasMatch(idText);
    if (isNumeric) {
      isIdValid = idText.length == 6;
    } else {
      isIdValid = idText.isValidEmail;
    }

    final isPasswordValid = passText.length >= 6;
    final valid = isIdValid && isPasswordValid;

    if (state.isFormValid != valid) {
      state = state.copyWith(isFormValid: valid);
    }
  }

  void togglePasswordVisibility() {
    state = state.copyWith(obscurePassword: !state.obscurePassword);
  }
}

final loginFormControllerProvider =
    NotifierProvider<LoginFormController, LoginFormState>(LoginFormController.new);
