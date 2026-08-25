import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/localization/app_localizations.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';

class PasswordStrengthMeter extends StatelessWidget {
  final String password;

  const PasswordStrengthMeter({super.key, required this.password});

  bool get hasLen => password.length >= 8 && password.length <= 16;
  bool get hasUpper => password.contains(RegExp(r'[A-Z]'));
  bool get hasLower => password.contains(RegExp(r'[a-z]'));
  bool get hasDigit => password.contains(RegExp(r'[0-9]'));
  bool get hasSpecial => password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

  int _calculateStrength() {
    if (password.isEmpty) return 0;
    int score = 0;
    if (hasLen) score++;
    if (hasUpper && hasLower && hasDigit) score++;
    if (hasSpecial) score++;
    if (score == 0) return 1;
    return score;
  }

  Widget _buildCheckPoint(bool satisfied, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            satisfied ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
            size: 18,
            color: satisfied ? Colors.green : AppColors.textSecondary.withValues(alpha: 0.6),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13.5,
                color: satisfied ? Colors.green.shade700 : AppColors.textSecondary,
                fontWeight: satisfied ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strength = _calculateStrength();
    final color = strength == 0
        ? AppColors.border
        : (strength == 1 ? Colors.red : (strength == 2 ? Colors.orange : Colors.green));
    final label = strength == 0
        ? AppLocalizations.passwordRequirementsTitle
        : (strength == 1
            ? AppLocalizations.passwordStrengthWeak
            : (strength == 2 ? AppLocalizations.passwordStrengthMedium : AppLocalizations.passwordStrengthStrong));

    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(
              3,
              (i) => Expanded(
                child: Container(
                  height: 5,
                  margin: EdgeInsets.only(right: i < 2 ? 6.0 : 0.0),
                  decoration: BoxDecoration(
                    color: (strength > 0 && i < strength) ? color : AppColors.border,
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.bold,
              color: strength == 0 ? AppColors.textSecondary : color,
            ),
          ),
          const SizedBox(height: 10),
          _buildCheckPoint(hasLen, AppLocalizations.reqLength),
          _buildCheckPoint(hasUpper, AppLocalizations.reqUpper),
          _buildCheckPoint(hasLower, AppLocalizations.reqLower),
          _buildCheckPoint(hasDigit, AppLocalizations.reqDigit),
          _buildCheckPoint(hasSpecial, AppLocalizations.reqSpecial),
        ],
      ),
    );
  }
}
