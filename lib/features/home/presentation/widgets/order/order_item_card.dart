import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import 'package:pos_system/features/home/presentation/models/product_model.dart';
import 'package:pos_system/features/home/presentation/widgets/order/order_icon_button.dart';

/// Order item widget for right panel cart display
class OrderItemWidget extends StatefulWidget {
  final OrderItem item;
  final ValueChanged<int>? onQuantityChanged;
  final VoidCallback? onRemove;

  const OrderItemWidget({
    Key? key,
    required this.item,
    this.onQuantityChanged,
    this.onRemove,
  }) : super(key: key);

  @override
  State<OrderItemWidget> createState() => _OrderItemWidgetState();
}

class _OrderItemWidgetState extends State<OrderItemWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Item header with edit button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 85.h,
                width: 85.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.r),
                  color: AppColors.neutral200,
                ),
                child: Image.asset(
                  widget.item.product.imageUrl,
                  height: 40.h,
                  width: 63.w,
                  fit: BoxFit.fill,
                  errorBuilder: (context, error, stackTrace) {
                    return Center(
                      child: Icon(
                        Icons.image_not_supported_outlined,
                        color: AppColors.gray400,
                        size: 32.sp,
                      ),
                    );
                  },
                ),
              ),
              SizedBox(width: 5.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodySmallSemiBold.copyWith(color: AppColors.neutral800),
                    ),
                    // if (widget.item.selectedAdditions.isNotEmpty)
                    //   Column(
                    //     crossAxisAlignment: CrossAxisAlignment.start,
                    //     children: [
                    //       SizedBox(height: 2.h),
                    //       Text(
                    //         'Additions:',
                    //         style: AppTextStyles.captionLabelRegular.copyWith(color: AppColors.neutral500),
                    //       ),
                    //       Text(
                    //         widget.item.selectedAdditions.join(', '),
                    //         maxLines: 2,
                    //         overflow: TextOverflow.ellipsis,
                    //         style: AppTextStyles.captionLabelMedium.copyWith(color: AppColors.neutral600),
                    //       ),
                    //     ],
                    //   ),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 2.h),
                          Text(
                            'Notes:',
                            style: AppTextStyles.captionLabelRegular.copyWith(color: AppColors.neutral500),
                          ),
                          Text(
                            widget.item.notes,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.captionLabelMedium.copyWith(color: AppColors.neutral600),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              OrderIconButton(
                icon: HugeIcons.strokeRoundedEdit04,
                onPressed: () {},
                height: 25.h,
                width: 25.w,
                backgroundColor: AppColors.primary,
                iconColor: AppColors.neutral50,
                iconSize: 13,
              ),
            ],
          ),
          SizedBox(height: 12.h),
          // Quantity controls and price
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Quantity controls
              Row(
                children: [
                  OrderIconButton(
                    onPressed: () {
                      if (widget.item.quantity > 1) {
                        widget.item.quantity--;
                        widget.onQuantityChanged?.call(widget.item.quantity);
                        setState(() {});
                      }
                    },
                    icon: HugeIcons.strokeRoundedRemove01,
                    height: 24.h,
                    width: 24.w,
                    backgroundColor: AppColors.neutral200,
                    iconSize: 12,
                    radius: 4,
                    iconColor: AppColors.neutral800,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    child: Text(
                      '${widget.item.quantity}',
                      style: AppTextStyles.bodySmallSemiBold.copyWith(color: AppColors.neutral800),
                    ),
                  ),
                  OrderIconButton(
                    onPressed: () {
                      widget.item.quantity++;
                      widget.onQuantityChanged?.call(widget.item.quantity);
                      setState(() {});
                    },
                    icon: HugeIcons.strokeRoundedAdd01,
                    height: 24.h,
                    width: 24.w,
                    backgroundColor: AppColors.primary,
                    iconSize: 12,
                    radius: 4,
                    iconColor: AppColors.neutral50,
                  ),
                ],
              ),
              // Price
              Text(
                '\$${widget.item.total.toStringAsFixed(2)}',
                style: AppTextStyles.bodyRegularSemiBold.copyWith(
                  color: AppColors.neutral800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
