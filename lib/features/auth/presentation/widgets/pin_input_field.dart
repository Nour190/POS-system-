import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import '../../../../core/theme/app_colors.dart';

class PinInputField extends StatelessWidget {
  final String? value;
  final bool isFocused;
  final int index;

  const PinInputField({
    Key? key,
    this.value,
    required this.isFocused,
    required this.index,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 55.w,
      height: 75.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isFocused ? AppColors.primary : AppColors.lightBorder,
          width: isFocused ? 2.5 : 1.5,
        ),
         color: Colors.white
        //     ? AppColors.primary.withOpacity(0.05)
        //     : AppColors.lightBackground,
      ),
      child: Center(
        child: Text(
          value ?? '',
          style: AppTextStyles.headingH2SemiBold.copyWith(color: AppColors.neutral950),
        ),
      ),
    );
  }
}
