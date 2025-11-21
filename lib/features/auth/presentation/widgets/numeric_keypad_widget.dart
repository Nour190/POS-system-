import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../core/theme/app_colors.dart';
import 'keypad_button.dart';

class NumericKeypadWidget extends StatelessWidget {
  final Function(String digit) onNumberPress;
  final Function() onDeletePress;
  final Function()? onCancelPress; // added callback for clear all

  const NumericKeypadWidget({
    Key? key,
    required this.onNumberPress,
    required this.onDeletePress,
    this.onCancelPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['CANCEL', '0', 'DEL'], // replaced left DEL with CANCEL
    ];

    return Column(
      children: [
        ...List.generate(
          keys.length,
              (rowIndex) => Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ...List.generate(
                  keys[rowIndex].length,
                      (colIndex) {
                    final key = keys[rowIndex][colIndex];
                    final isDelete = key == 'DEL';
                    final isCancel = key == 'CANCEL'; // added cancel check

                    IconData? buttonIcon;
                    if (isDelete) {
                      buttonIcon = Icons.backspace_outlined;
                    } else if (isCancel) {
                      buttonIcon = Icons.cancel_presentation_rounded;
                    }

                    return KeypadButton(
                      label: key,
                      isDelete: isDelete || isCancel, // style cancel like delete button
                      icon: buttonIcon, // pass icon instead of text
                      onPressed: () {
                        if (isCancel) {
                          onCancelPress?.call(); // call cancel callback
                        } else if (isDelete) {
                          onDeletePress();
                        } else {
                          onNumberPress(key);
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
