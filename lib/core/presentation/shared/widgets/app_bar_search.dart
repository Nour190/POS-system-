import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/core/managers/global_cubit.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import 'package:pos_system/core/utils/responsive.dart';

class AppBarSearch extends StatefulWidget {
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final String hintText;

  const AppBarSearch({
    Key? key,
    this.onChanged,
    this.onClear,
    this.hintText = 'Search here...',
  }) : super(key: key);

  @override
  State<AppBarSearch> createState() => _AppBarSearchState();
}

class _AppBarSearchState extends State<AppBarSearch> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GlobalCubit, GlobalState>(
      builder: (context, state) {
        return Container(
          height: 48.h,
          width: Responsive.isMobile ? 250.w : 380.w,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColors.gray100,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(
              color: state.isSearchFocused
                  ? AppColors.primary
                  : AppColors.lightBorder,
              width: 1.5,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.search,
                color: AppColors.gray400,
                size: 20.sp,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: TextField(
                  controller: _controller,
                  onChanged: (value) {
                    context.read<GlobalCubit>().updateSearchQuery(value);
                    widget.onChanged?.call(value);
                  },
                  onTap: () {
                    context.read<GlobalCubit>().setSearchFocused(true);
                  },
                  decoration: InputDecoration(
                    hintText: widget.hintText,
                    hintStyle: AppTextStyles.bodySmallRegular.copyWith(
                      color: AppColors.gray400,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                  style: AppTextStyles.bodySmallRegular,
                ),
              ),
              if (state.searchQuery.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _controller.clear();
                    context.read<GlobalCubit>().clearSearch();
                    widget.onClear?.call();
                  },
                  child: Icon(
                    Icons.close,
                    color: AppColors.gray400,
                    size: 18.sp,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
