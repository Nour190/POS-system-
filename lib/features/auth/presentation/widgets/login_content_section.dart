import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/core/presentation/shared/widgets/custom_shared_button.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/pin_login_cubit.dart';
import 'account_dropdown_widget.dart';
import 'pin_input_section.dart';
import 'numeric_keypad_widget.dart';
// import '../../../../core/presentation/shared/widgets/custom_button.dart';
import '../../../../core/theme/app_text_styles.dart';

class LoginContentSection extends StatefulWidget {
  const LoginContentSection({Key? key}) : super(key: key);

  @override
  State<LoginContentSection> createState() => _LoginContentSectionState();
}

class _LoginContentSectionState extends State<LoginContentSection> {
  bool _isAccountSelected = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 100.w,
            vertical: 50.h,
          ),
          child: BlocConsumer<PinLoginCubit, PinLoginState>(
            listener: (context, state) {
              if (state.selectedAccount.isNotEmpty) {
                setState(() => _isAccountSelected = true);
              }
              if (state.error != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.error!),
                    backgroundColor: AppColors.error,
                  ),
                );
              }
              if (state.isSuccess) {
                Navigator.pushReplacementNamed(context, '/dashboard');
              }
            },
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'auth.chooseAccount'.tr(),
                    style: AppTextStyles.bodyRegularRegular,
                  ),
                  8.verticalSpace,

                  SizedBox(
                    height: 70.h,
                    child: Placeholder(
                      color: Colors.transparent,
                    ),
                  ),
                  10.verticalSpace,

                  Text(
                    'auth.enterPinInstruction'.tr(),
                    style: AppTextStyles.bodySmallRegular,
                  ),
                  16.verticalSpace,

                  PinInputSection(
                    pinLength: state.pin.length,
                  ),
                  20.verticalSpace,

                  NumericKeypadWidget(
                    onNumberPress: (digit) {
                      context.read<PinLoginCubit>().addDigit(digit);
                    },
                    onDeletePress: () {
                      context.read<PinLoginCubit>().deleteDigit();
                    },
                    onCancelPress: () {
                      context.read<PinLoginCubit>().resetPin();
                    },
                  ),
                  20.verticalSpace,
                  CustomSharedButton(
                    label: 'auth.signIn'.tr(),
                    onPressed: () {
                      if (state.pin.length == 6) {
                        context.read<PinLoginCubit>().submitPin();
                      }
                    },
                    width: double.infinity,
                    height: 56.h,
                    backgroundColor: AppColors.primary,
                    textColor: Colors.white,
                  ),

                //  20.verticalSpace,
                ],
              );
            },
          ),
        ),

        Positioned(
          left: 97.w,
          right: 97.w,
          top: 85.h,
          child: BlocBuilder<PinLoginCubit, PinLoginState>(
            builder: (context, state) {
              return AccountDropdownWidget(
                selectedAccount: state.selectedAccount,
                selectedRole: state.selectedRole,
                isSelected: _isAccountSelected,
                onAccountSelected: (account, role) {
                  context.read<PinLoginCubit>().selectAccount(account, role);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
