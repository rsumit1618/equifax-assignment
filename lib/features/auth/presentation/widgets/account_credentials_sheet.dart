import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';
import 'package:equifax_assignment/core/widgets/app_loader_overlay.dart';
import 'package:equifax_assignment/core/widgets/custom_button.dart';
import 'package:equifax_assignment/features/auth/presentation/widgets/account_credentials_fields.dart';

class AccountCredentialsSheet extends StatefulWidget {
  final Future<void> Function(String empId, String password) onSubmit;

  const AccountCredentialsSheet({super.key, required this.onSubmit});

  static Future<void> show({required BuildContext context, required Future<void> Function(String empId, String password) onSubmit}) {
    return showModalBottomSheet(
      context: context, isScrollControlled: true, useSafeArea: true, backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => FractionallySizedBox(heightFactor: 0.96, child: AccountCredentialsSheet(onSubmit: onSubmit)),
    );
  }

  @override
  State<AccountCredentialsSheet> createState() => _AccountCredentialsSheetState();
}

class _AccountCredentialsSheetState extends State<AccountCredentialsSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _empIdController = TextEditingController();
  late final TextEditingController _passwordController = TextEditingController();
  late final TextEditingController _confirmPasswordController = TextEditingController();

  bool _isPasswordVisible = false; bool _isConfirmPasswordVisible = false;
  bool _isFormValid = false; bool _isLoading = false;

  @override
  void dispose() {
    _empIdController.dispose(); _passwordController.dispose(); _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateForm() {
    final empId = _empIdController.text.trim(), pass = _passwordController.text, confirmPass = _confirmPasswordController.text;
    final isIdValid = empId.contains('@') ? empId.isValidEmail : RegExp(r'^[0-9]{6}$').hasMatch(empId);
    final hasLen = pass.length >= 8 && pass.length <= 16;
    final hasUpper = pass.contains(RegExp(r'[A-Z]')), hasLower = pass.contains(RegExp(r'[a-z]')), hasDigit = pass.contains(RegExp(r'[0-9]')), hasSpecial = pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    final isPassValid = hasLen && hasUpper && hasLower && hasDigit && hasSpecial;
    final isMatch = confirmPass.isNotEmpty && confirmPass == pass;
    final valid = isIdValid && isPassValid && isMatch;
    if (valid != _isFormValid) setState(() => _isFormValid = valid); else setState(() {});
  }

  void _onConfirm() async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (_formKey.currentState?.validate() ?? false) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 1));
      if (mounted) await widget.onSubmit(_empIdController.text.trim(), _passwordController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    return AppLoaderOverlay(
      isLoading: _isLoading,
      child: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, top: 12, bottom: 20 + bottomInset),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.badge_outlined, color: AppColors.primary, size: 24),
                  const SizedBox(width: 8),
                  Expanded(child: Text(AppLocalizations.setCredentialsTitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
                  IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                ],
              ),
              const Divider(height: 20),
              Expanded(
                child: SingleChildScrollView(
                  keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                  child: AccountCredentialsFields(
                    empIdController: _empIdController, passwordController: _passwordController, confirmPasswordController: _confirmPasswordController,
                    isPasswordVisible: _isPasswordVisible, isConfirmPasswordVisible: _isConfirmPasswordVisible,
                    onTogglePasswordVisible: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                    onToggleConfirmPasswordVisible: () => setState(() => _isConfirmPasswordVisible = !_isConfirmPasswordVisible),
                    onChanged: _validateForm,
                  ),
                ),
              ),
              CustomButton(text: AppLocalizations.completeRegistration, isLoading: _isLoading, onPressed: (_isFormValid && !_isLoading) ? _onConfirm : null),
            ],
          ),
        ),
      ),
    );
  }
}
