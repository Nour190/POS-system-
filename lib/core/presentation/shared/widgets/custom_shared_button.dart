import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';

/// Custom reusable button with flexible styling
class CustomSharedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double borderRadius;
  final bool isOutlined;
  final bool isLoading;
  final bool enabled;

  const CustomSharedButton({
    Key? key,
    required this.label,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius = 12,
    this.isOutlined = false,
    this.isLoading = false,
    this.enabled = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? 48.h,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled && !isLoading ? onPressed : null,
          borderRadius: BorderRadius.circular(borderRadius.r),
          child: Container(
            height: height ??48.h,
            decoration: BoxDecoration(
              color: isOutlined ? Colors.transparent : (backgroundColor ?? AppColors.primary),

              borderRadius: BorderRadius.circular(borderRadius.r),
            ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                width: 20.w,
                height: 20.w,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    textColor ?? Colors.white,
                  ),
                ),
              )
                  : Text(
                label,
                style: AppTextStyles.buttonTextSemiBold.copyWith(
                  color: textColor ?? (isOutlined ? (backgroundColor ?? AppColors.primary) : Colors.white),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
