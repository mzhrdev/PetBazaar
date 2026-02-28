import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;
  final bool isLoading;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isPrimary = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        style:
            ElevatedButton.styleFrom(
              foregroundColor: isPrimary ? Colors.white : AppColors.primary,
              side: isPrimary
                  ? BorderSide.none
                  : const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: isPrimary ? 2 : 0,
            ).copyWith(
              backgroundColor: WidgetStateProperty.resolveWith<Color>((
                Set<WidgetState> states,
              ) {
                if (states.contains(WidgetState.disabled)) {
                  return isPrimary
                      ? AppColors.primary.withOpacity(0.5)
                      : Colors.white.withOpacity(0.5);
                }
                if (states.contains(WidgetState.hovered)) {
                  return isPrimary
                      ? AppColors.primaryDark
                      : AppColors.primaryLight.withOpacity(0.1);
                }
                return isPrimary ? AppColors.primary : Colors.white;
              }),
            ),
        onPressed: isLoading ? null : onPressed,
        child: isLoading
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                text,
                style: AppTextStyles.buttonText.copyWith(
                  color: isPrimary ? Colors.white : AppColors.primary,
                ),
              ),
      ),
    );
  }
}
