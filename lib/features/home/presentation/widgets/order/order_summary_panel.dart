import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pos_system/core/presentation/shared/widgets/custom_shared_button.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import 'package:pos_system/features/home/presentation/cubit/order_cubit.dart';
import 'package:pos_system/features/home/presentation/widgets/order/dashed_line.dart';
import 'package:pos_system/features/home/presentation/widgets/order/order_icon_button.dart';
import 'package:pos_system/features/home/presentation/widgets/order/order_item_card.dart';
import 'package:pos_system/features/home/presentation/widgets/order/order_summary_row.dart';

class OrderSummaryPanel extends StatelessWidget {
  const OrderSummaryPanel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderCubit, OrderState>(
      builder: (context, state) {
        final orderItems = state.orderItems;
        final isDineIn = state.orderType == OrderType.dineIn;

        // Calculate totals
        double subtotal = 0;
        for (var item in orderItems) {
          subtotal += item.total;
        }
        final tax = subtotal * 0.10;
        final discount = 4.00; // Hardcoded for now as per original
        final total = subtotal + tax - discount;

        return ClipRect(
          child: Container(
            height: double.infinity,
            color: AppColors.lightSurface,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Order header
                Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OrderIconButton(
                        onPressed: () {},
                        icon: HugeIcons.strokeRoundedInvoice02,
                      ),
                      Column(
                        children: [
                          Text(
                            "Ahmed's Order",
                            style: AppTextStyles.headingH3Medium,
                          ),
                          Text(
                            'Order Number. #00445',
                            style: AppTextStyles.captionLabelRegular,
                          ),
                        ],
                      ),
                      OrderIconButton(
                        onPressed: () {},
                        icon: HugeIcons.strokeRoundedEdit04,
                      ),
                    ],
                  ),
                ),

                // Order type tabs
                Padding(
                  padding: EdgeInsets.only(left: 16.w, right: 16.w),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.neutral300,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomSharedButton(
                            label: 'Dine in',
                            onPressed: () {
                              context.read<OrderCubit>().updateOrderType(OrderType.dineIn);
                            },
                            backgroundColor: isDineIn ? AppColors.primary : Colors.white,
                            textColor: isDineIn ? AppColors.neutral50 : AppColors.neutral500,
                            height: 60.h,
                            borderRadius: 8.r,
                            isOutlined: !isDineIn,
                          ),
                        ),

                        Expanded(
                          child: CustomSharedButton(
                            label: 'Takeaway',
                            onPressed: () {
                              context.read<OrderCubit>().updateOrderType(OrderType.takeaway);
                            },
                            backgroundColor: !isDineIn ? AppColors.primary : Colors.white,
                            textColor: !isDineIn ? AppColors.neutral50 : AppColors.neutral500,
                            isOutlined: isDineIn,
                            height: 60.h,
                            borderRadius: 8.r,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Items list
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: 16.h,
                      left: 16.w,
                      right: 16.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Items',
                              style: AppTextStyles.bodyRegularSemiBold
                                  .copyWith(color: AppColors.neutral950),
                            ),
                            SizedBox(width: 8.w),
                            Center(
                              child: Container(
                                height: 20.h,
                                width: 18.w,
                                decoration: BoxDecoration(
                                  color: AppColors.neutral200,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    "${orderItems.length}",
                                    style: AppTextStyles
                                        .captionLabelSemiBold
                                        .copyWith(
                                      color: AppColors.neutral950,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.h),
                        if (orderItems.isEmpty)
                          Center(
                            child: Text(
                              'No items added',
                              style: AppTextStyles.bodySmallRegular
                                  .copyWith(color: AppColors.gray400),
                            ),
                          )
                        else
                          Expanded(
                            child: SizedBox(
                              height: double.infinity,
                              child: ListView.separated(
                                itemCount: orderItems.length,
                                separatorBuilder: (context, index) =>
                                    DashedLine(
                                      color: AppColors.neutral300,
                                      dashWidth: 10.w,
                                      dashSpace: 4.w,
                                      height: 2.h,
                                    ),
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 10,
                                    ),
                                    child: OrderItemWidget(
                                      item: orderItems[index],
                                      onQuantityChanged: (quantity) {
                                        context.read<OrderCubit>().updateQuantity(index, quantity);
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                // Order summary
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20.r),
                    ),
                    boxShadow: orderItems.isEmpty
                        ? [
                      BoxShadow(
                        blurStyle: BlurStyle.normal,
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 40,
                        spreadRadius: 10,
                        offset: const Offset(
                          0,
                          -16,
                        ), // shadow from top
                      ),
                    ]
                        : [
                      BoxShadow(
                        blurStyle: BlurStyle.normal,
                        color: Colors.black.withOpacity(0.25),
                        blurRadius: 40,
                        spreadRadius: 0,
                        offset: const Offset(
                          25,
                          -18,
                        ), // shadow from top
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      children: [
                        SummaryRow(label: 'Subtotal', value: '\$${subtotal.toStringAsFixed(2)}', isSemiBold: true,),
                        SizedBox(height: 8.h),
                        SummaryRow(
                          label: 'Tax(10%)',
                          value: '\$${tax.toStringAsFixed(2)}',
                        ),
                        SizedBox(height: 8.h),
                        SummaryRow(
                          label: 'Discount',
                          value: '\$${discount.toStringAsFixed(2)}',
                          labelColor: AppColors.green700,
                          valueColor: AppColors.green700,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: SizedBox(
                            width: double.infinity,
                            child: DashedLine(
                              color: AppColors.neutral300,
                              dashWidth: 10.w,
                              dashSpace: 4.w,
                              height: 2.h,
                            ),
                          ),
                        ),
                        SummaryRow(
                          label: 'Total',
                          value: '\$${total.toStringAsFixed(2)}',
                          isBold: true,
                        ),
                        SizedBox(height: 16.h),
                        CustomSharedButton(
                          label: 'Charge \$${total.toStringAsFixed(2)}',
                          onPressed: () {},
                          width: double.infinity,
                          height: 48.h,
                          backgroundColor: AppColors.primary,
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
