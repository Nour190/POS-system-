import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/core/presentation/shared/widgets/app_bar_search.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final Function(String)? onSearchChanged;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.trailing,
    this.onSearchChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 76.h,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      color: AppColors.lightSurface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Title
          Center(
            child: Text(
              title,
              style: AppTextStyles.displayTitleBold.copyWith(
                color: AppColors.neutral950,
              ),
            ),
          ),
          // Trailing widget or default search bar
          Center(
            child: trailing ??
                AppBarSearch(
                  onChanged: onSearchChanged ?? (_) {},
                ),
          ),
        ],
      ),
    );
  }
}
