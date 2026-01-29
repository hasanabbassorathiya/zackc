import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/App_Color_image/All_Colors/all_colors.dart';
import 'package:cryptoandcoapp/New_Modules/Custom%20Widgets/Text/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomSmallSizeButton extends StatelessWidget {
  final String label;
  final Color? color;
  final double? width;
  final VoidCallback? onTap;

  const CustomSmallSizeButton({
    super.key,
    this.color,
    required this.label,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 5.h,
        width: width ?? 25.w,
        decoration: BoxDecoration(
          // Use Gradient if available, fallback to color
          gradient: AppAllColours.primaryGradient,
          borderRadius: BorderRadius.circular(12.sp),
          boxShadow: [
            BoxShadow(
              color: AppAllColours.buttonBg.withOpacity(0.3),
              offset: const Offset(0, 4),
              blurRadius: 10,
            ),
          ],
        ),
        child: Center(
          child: CustomText(
            label: label,
            fontWeight: FontWeight.w600, // Slightly bolder for better readability
            fontSize: 16.sp,
            fontColour: AppAllColours.buttonText, // Dark text on yellow
          ),
        ),
      ),
    );
  }
}

class CustomLargeSizeButton extends StatelessWidget {
  final String label;
  final Color? color;
  final double? width;
  final VoidCallback? onTap;

  const CustomLargeSizeButton({
    super.key,
    this.color,
    required this.label,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 6.h, // Slightly taller for better touch target
        width: width,
        decoration: BoxDecoration(
          gradient: AppAllColours.primaryGradient,
          borderRadius: BorderRadius.circular(16.sp), // More rounded
          boxShadow: [
            BoxShadow(
              color: AppAllColours.buttonBg.withOpacity(0.4),
              offset: const Offset(0, 4),
              blurRadius: 12,
            ),
          ],
        ),
        child: Center(
          child: CustomText(
            label: label,
            fontWeight: FontWeight.w700,
            fontSize: 17.sp,
            fontColour: AppAllColours.buttonText,
          ),
        ),
      ),
    );
  }
}
