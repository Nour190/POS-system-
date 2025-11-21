import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pos_system/core/managers/global_cubit.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/utils/responsive.dart';
import 'package:pos_system/generated/assets.dart';

/// Reusable left side navigation widget with icon-based navigation
class LeftSideNav extends StatelessWidget {
  final List<List<List<dynamic>>> navIcons;
  final List<String>? navLabels;
  final ValueChanged<int>? onNavItemTap;

  const LeftSideNav({
    Key? key,
    this.navIcons = const [
      HugeIcons.strokeRoundedHome08,
      HugeIcons.strokeRoundedRestaurantTable,
      HugeIcons.strokeRoundedTask02,
      HugeIcons.strokeRoundedSettings02,
    ],
    this.navLabels,
    this.onNavItemTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GlobalCubit, GlobalState>(
      builder: (context, state) {
        return Container(
          decoration: BoxDecoration(
            border: Border(
              right: BorderSide(
                color: AppColors.neutral300,
                width: 1.0,
              ),
            ),
            color: AppColors.lightSurface,
            // border: Border.fromBorderSide()
          ),
          width: Responsive.isMobile ? 70.w : 88.w,

          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 16.h,right: 16.w,left: 16.w),
                child: Image.asset(Assets.imagesLogo,height: 50.h,width:52.w,fit: BoxFit.fill,),
              ),
              SizedBox(height: 65.h,),
              // Navigation items
              Expanded(
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: navIcons.length,
                  itemBuilder: (context, index) {
                    final isSelected = state.selectedNavIndex == index;
                    return GestureDetector(
                      onTap: () {
                        context.read<GlobalCubit>().selectNavItem(index);
                        onNavItemTap?.call(index);
                      },
                      child: AnimatedContainer(
                        height:56.h ,
                        width: 56.w,
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsets.symmetric(
                          vertical: 8.h,
                          horizontal: 12.w,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.neutral100,
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Center(
                          child: HugeIcon(
                            icon: navIcons[index],
                            color: isSelected
                                ? AppColors.neutral50
                                : AppColors.neutral500,
                            size: 24.sp,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              // Logo or bottom icon
              Padding(
                padding: EdgeInsets.only(bottom: 20.h),
                child:InkWell(
                  onTap: (){},
                  child: Container(
                    height:56.h ,
                    width: 56.w,
                    margin: EdgeInsets.symmetric(
                      vertical: 8.h,
                      horizontal: 12.w,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.neutral100,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: HugeIcon(
                        icon: HugeIcons.strokeRoundedLogout02,
                        color:AppColors.neutral500,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
