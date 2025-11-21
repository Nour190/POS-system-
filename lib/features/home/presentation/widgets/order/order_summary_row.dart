import 'package:flutter/material.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';

class SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? labelColor;
  final Color? valueColor;
  final bool isBold;
  final bool isSemiBold;
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.labelColor,
    this.valueColor,
    this.isBold = false,
    this.isSemiBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isSemiBold
              ? AppTextStyles.bodyRegularMedium.copyWith(
                  color: labelColor ?? AppColors.neutral700,
                )
              : isBold
              ? AppTextStyles.headingH3Medium.copyWith(
                  color: labelColor ?? AppColors.neutral950,
                )
              : AppTextStyles.bodySmallRegular.copyWith(
                  color: labelColor ?? AppColors.neutral500,
                ),
        ),
        Text(
          value,
          style: isSemiBold
              ? AppTextStyles.bodyRegularMedium.copyWith(
            color: valueColor ?? AppColors.neutral700,
          )
              : isBold
              ? AppTextStyles.headingH3Medium.copyWith(
            color: valueColor ?? AppColors.neutral950,
          )
              : AppTextStyles.bodySmallRegular.copyWith(
            color: valueColor ?? AppColors.neutral500,
          ),
        ),
      ],
    );
  }
}
