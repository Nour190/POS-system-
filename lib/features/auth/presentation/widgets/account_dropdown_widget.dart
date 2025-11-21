import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class UserModel {
  final String name;
  final String role;
  final String? avatarUrl;

  UserModel({
    required this.name,
    required this.role,
    this.avatarUrl,
  });

  String getFirstCharacter() => name.isNotEmpty ? name[0].toUpperCase() : '?';
}

class AccountDropdownWidget extends StatefulWidget {
  final String selectedAccount;
  final String selectedRole;
  final bool isSelected;
  final Function(String account, String role) onAccountSelected;

  const AccountDropdownWidget({
    Key? key,
    required this.selectedAccount,
    required this.selectedRole,
    required this.onAccountSelected,
    this.isSelected = false,
  }) : super(key: key);

  @override
  State<AccountDropdownWidget> createState() => _AccountDropdownWidgetState();
}

class _AccountDropdownWidgetState extends State<AccountDropdownWidget> {
  bool _isExpanded = false;
  final LayerLink _layerLink = LayerLink();

  final List<UserModel> users = [
    UserModel(
      name: 'Mohamed Ahmed',
      role: 'Cashier',
      avatarUrl: null,
    ),
    UserModel(
      name: 'Ahmed Kamel',
      role: 'Cashier',
      avatarUrl: null,
    ),
    UserModel(
      name: 'Nour El Sayed',
      role: 'Cashier',
      avatarUrl: null,
    ),
    UserModel(
      name: 'Khaled Hassan',
      role: 'Cashier',
      avatarUrl: null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final selectedUser = users.firstWhere(
          (u) => u.name == widget.selectedAccount,
      orElse: () => users.first,
    );

    return CompositedTransformTarget(
      link: _layerLink,
      child: Column(
        children: [

          GestureDetector(
            onTap: () {
              setState(() => _isExpanded = !_isExpanded);
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: _isExpanded?BorderRadius.only(topLeft: Radius.circular(18.r),topRight:  Radius.circular(18.r)):BorderRadius.circular(18.r),
                color: AppColors.lightBackground,
                boxShadow: _isExpanded
                    ? [
                  BoxShadow(
                    color: AppColors.shadowColor,
                    blurRadius: 18.r,
                    spreadRadius: -5,
                    offset: Offset(0, 4.h),
                  ),
                ]
                    : [],
              ),
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 8.h,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _isExpanded?Text(
                "auth.chooseUser".tr(),
                style: AppTextStyles.bodySmallMedium,
              ):Row(
                    children: [
                      _buildAvatar(selectedUser),
                      12.horizontalSpace,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.selectedRole,
                            style: AppTextStyles.captionLabelRegular,
                          ),
                          4.verticalSpace,
                          Text(
                            widget.selectedAccount,
                            style: AppTextStyles.bodySmallMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: AppColors.neutral700,
                    size: 24.sp,
                  ),
                ],
              ),
            ),
          ),
          if (_isExpanded)
            Container(
              constraints: BoxConstraints(maxHeight: 300.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(18.r),bottomRight:  Radius.circular(18.r)),
                color:AppColors.lightBackground,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadowColor,
                    blurRadius: 18.r,
                    spreadRadius: -5,
                    offset: Offset(0, 30.h),
                  ),
                ],

              ),
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.symmetric(vertical: 8.h),
                itemCount: users.length,
                // separatorBuilder: (context, index) => Divider(
                //   height: 1,
                //   color: AppColors.lightBorder,
                //   indent: 16.w,
                //   endIndent: 16.w,
                // ),
                itemBuilder: (context, index) {
                  final user = users[index];
                  return InkWell(
                    onTap: () {
                      widget.onAccountSelected(user.name, user.role);
                      setState(() => _isExpanded = false);
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16.w,
                        vertical: 8.h,
                      ),
                      child: Row(
                        children: [
                          _buildAvatar(user, size: 35.w),
                          12.horizontalSpace,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.role,
                                style: AppTextStyles.captionLabelRegular,
                              ),
                              4.verticalSpace,
                              Text(
                                user.name,
                                style: AppTextStyles.bodySmallMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildAvatar(UserModel user, {double? size}) {
    final avatarSize = size ?? 38.w;
    return Container(
      width: avatarSize,
      height: avatarSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary.withOpacity(0.1),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: user.avatarUrl != null
          ? ClipOval(
        child: Image.network(
          user.avatarUrl!,
          fit: BoxFit.cover,
        ),
      )
          : Center(
        child: Text(
          user.getFirstCharacter(),
          style: TextStyle(
            fontSize: (avatarSize * 0.4).sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
