import 'package:flutter/material.dart';
import 'package:equifax_assignment/core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double height;
  final double borderRadius;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? padding;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.prefixIcon,
    this.suffixIcon,
    this.height = 50.0,
    this.borderRadius = 10.0,
    this.textStyle,
    this.padding,
  });

  Widget _buildContent(Color contentColor) {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(contentColor),
        ),
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (prefixIcon != null) ...[prefixIcon!, const SizedBox(width: 8)],
        Flexible(
          child: Text(
            text,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textStyle ??
                TextStyle(color: contentColor, fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        if (suffixIcon != null) ...[const SizedBox(width: 8), suffixIcon!],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final radiusBorder = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(borderRadius),
    );

    if (isOutlined) {
      final color = textColor ?? backgroundColor ?? AppColors.primary;
      return OutlinedButton(
        onPressed: isLoading ? null : onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: Size(double.infinity, height),
          padding: padding,
          side: BorderSide(color: backgroundColor ?? AppColors.primary),
          shape: radiusBorder,
        ),
        child: _buildContent(color),
      );
    }

    final color = textColor ?? Colors.white;
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.primary,
        foregroundColor: color,
        minimumSize: Size(double.infinity, height),
        padding: padding,
        shape: radiusBorder,
      ),
      child: _buildContent(color),
    );
  }
}
