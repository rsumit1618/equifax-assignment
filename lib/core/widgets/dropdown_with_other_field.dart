import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/extensions/string_extensions.dart';
import 'package:equifax_assignment/core/utils/single_space_input_formatter.dart';
import 'package:equifax_assignment/core/widgets/custom_text_field.dart';

class DropdownWithOtherField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextEditingController otherController;
  final String otherLabel;
  final TextInputType? otherKeyboardType;
  final String? Function(String?)? validator;
  final VoidCallback? onTap;
  final bool isEditing;

  const DropdownWithOtherField({
    super.key,
    required this.label,
    required this.controller,
    required this.otherController,
    required this.otherLabel,
    this.otherKeyboardType,
    this.validator,
    this.onTap,
    this.isEditing = true,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, val, _) {
        final isOther = val.text == 'Other';
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GestureDetector(
              onTap: isEditing ? onTap : null,
              child: AbsorbPointer(
                absorbing: isEditing,
                child: CustomTextField(
                  label: label,
                  controller: controller,
                  readOnly: !isEditing,
                  suffixIcon: isEditing ? const Icon(Icons.arrow_drop_down) : null,
                  validator: validator,
                ),
              ),
            ),
            if (isEditing && isOther) ...[
              const SizedBox(height: 12),
              CustomTextField(
                label: otherLabel,
                controller: otherController,
                readOnly: false,
                keyboardType: otherKeyboardType ?? TextInputType.text,
                inputFormatters: [const SingleSpaceInputFormatter()],
                validator: isOther ? (v) => (v == null || !v.isNotNullOrEmpty) ? 'Please specify' : null : null,
              ),
            ],
          ],
        );
      },
    );
  }
}
