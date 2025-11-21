import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pos_system/core/theme/app_colors.dart';

class OrderIconButton extends StatelessWidget {
  final List<List<dynamic>> icon;
  final VoidCallback onPressed;
  final double iconSize;
  final double radius;
  final double? height;
  final double? width ;
  final Color? iconColor;
  final Color? backgroundColor;

  const OrderIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.iconSize = 22,
    this.radius = 8,
    this.iconColor,
    this.backgroundColor,
    this.height,
    this.width
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height:height?? 48.h,
      width: width?? 48.w,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.lightBackground,
        borderRadius: BorderRadius.circular(radius.r),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        style: ButtonStyle(
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(8.r),
            ),
          ),
        ),
        onPressed: onPressed,
        icon: HugeIcon(icon: icon, size:iconSize.sp, color: iconColor),
      ),
    );
  }
}
