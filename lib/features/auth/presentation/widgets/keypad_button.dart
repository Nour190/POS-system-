import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';

class KeypadButton extends StatelessWidget {
  final String label;
  final bool isDelete;
  final VoidCallback onPressed;
  final IconData? icon; // added optional icon parameter

  const KeypadButton({
    Key? key,
    required this.label,
    required this.isDelete,
    required this.onPressed,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AspectRatio(
        aspectRatio: 120.w/60.h,
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            color: isDelete
                ? AppColors.lightBackground
                : AppColors.lightBackground,
            // border: Border.all(
            //   color: AppColors.lightBorder,
            //   width: 1.5,
            // ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(10.r),
              highlightColor: AppColors.primary.withOpacity(0.1),
              splashColor: AppColors.primary.withOpacity(0.2),
              child: Center(
                child: icon != null
                    ? Icon(
                  icon,
                  size: 24.sp,
                  color: isDelete
                      ? AppColors.neutral700
                      : AppColors.neutral900,
                )
                    : Text(
                  label,
                  style:AppTextStyles.headingH2SemiBold
                  // TextStyle(
                  //   fontSize: 18.sp,
                  //   fontWeight: FontWeight.w600,
                  //   color: isDelete
                  //       ? AppColors.lightTextSecondary
                  //       : AppColors.lightTextPrimary,
                  // ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
