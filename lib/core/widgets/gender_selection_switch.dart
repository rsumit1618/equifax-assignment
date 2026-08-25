import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';

class GenderSelectionSwitch extends StatelessWidget {
  final String gender;
  final ValueChanged<String>? onChanged;
  final bool readOnly;
  final String? errorText;

  const GenderSelectionSwitch({
    super.key,
    required this.gender,
    this.onChanged,
    this.readOnly = false,
    this.errorText,
  });

  Widget _buildGenderOption({
    required BuildContext context,
    required String title,
    required IconData icon,
    required bool isSelected,
  }) {
    const primaryColor = AppColors.primary;

    return Expanded(
      child: GestureDetector(
        onTap: (!readOnly && onChanged != null) ? () => onChanged!(title) : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          decoration: BoxDecoration(
            color: isSelected ? primaryColor.withValues(alpha: 0.08) : Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: errorText != null && !isSelected
                  ? AppColors.error
                  : isSelected
                      ? primaryColor
                      : AppColors.border,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 20,
                color: isSelected ? primaryColor : AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? primaryColor : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMale = gender == 'Male';
    final isFemale = gender == 'Female';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Gender',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Color(0xFF424242),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            _buildGenderOption(
              context: context,
              title: 'Male',
              icon: Icons.male,
              isSelected: isMale,
            ),
            const SizedBox(width: 12),
            _buildGenderOption(
              context: context,
              title: 'Female',
              icon: Icons.female,
              isSelected: isFemale,
            ),
          ],
        ),
        if (errorText != null) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              errorText!,
              style: const TextStyle(color: AppColors.error, fontSize: 12),
            ),
          ),
        ],
      ],
    );
  }
}
