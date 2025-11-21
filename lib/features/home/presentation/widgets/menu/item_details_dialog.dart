import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pos_system/core/presentation/shared/widgets/custom_shared_button.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import 'package:pos_system/features/home/presentation/models/product_model.dart';
import 'package:pos_system/features/home/presentation/widgets/order/order_icon_button.dart';
import 'package:pos_system/features/home/presentation/widgets/order/order_summary_row.dart';

class ItemDetailModal extends StatefulWidget {
  final ProductModel product;
  final OrderItem? existingItem;
  final ValueChanged<OrderItem> onAddToOrder;

  const ItemDetailModal({
    Key? key,
    required this.product,
    this.existingItem,
    required this.onAddToOrder,
  }) : super(key: key);

  @override
  State<ItemDetailModal> createState() => _ItemDetailModalState();
}

class _ItemDetailModalState extends State<ItemDetailModal> {
  late int quantity;
  late List<String> selectedAdditions;
  late TextEditingController notesController;

  // Available additions (from UI design)
  final List<String> availableAdditions = [
    'French fries',
    'Buffalo wings',
    'Mushroom',
    'Spinach dip',
    'Onion rings',
    'Stuffed mushrooms',
    'Caesar salad',
    'Bruschetta',
    'Garlic bread',
    'Potato skins',
    'Mozzarella sticks',
  ];

  @override
  void initState() {
    super.initState();
    quantity = widget.existingItem?.quantity ?? 1;
    selectedAdditions = List.from(widget.existingItem?.selectedAdditions ?? []);
    notesController = TextEditingController(text: widget.existingItem?.notes ?? '');
  }

  @override
  void dispose() {
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      // insetPadding: EdgeInsets.symmetric(horizontal: 24.w,vertical: 24.h),
      child: Container(
        padding: EdgeInsets.all(24.sp),
        height: double.infinity,
        width: double.infinity,
        constraints: BoxConstraints(maxWidth: 776.w,maxHeight: 550.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child:
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.all(
                       Radius.circular(16.r),
                    ),
                    child: Container(
                      height: 221.h,
                      width: double.infinity,
                      color: AppColors.neutral200,
                      child: Image.network(
                        widget.product.imageUrl,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.fill,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              color: AppColors.gray400,
                              size: 64.sp,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Spacer(flex: 16,),
                  SummaryRow(label: widget.product.name, value: '\$${widget.product.price.toStringAsFixed(2)}',isBold: true,labelColor: AppColors.neutral800, valueColor: AppColors.blue500,),
                  Spacer(flex: 12,),
                  if (widget.product.description != null)
                                Text(
                                  widget.product.description!,
                                  style: AppTextStyles.captionLabelRegular
                                      .copyWith(color: AppColors.neutral600),
                                  maxLines: 5,
                                  overflow: TextOverflow.ellipsis,
                                  //textAlign: TextAlign.justify,
                                ),
                  Spacer(flex: 61,),
                  Row(
                    children: [
                      OrderIconButton(
                        onPressed: () {
                       if (quantity > 1) {
                                  setState(() {
                                    quantity--;
                                  });
                                }
                        },
                        icon: HugeIcons.strokeRoundedRemove01,
                        height: 35.h,
                        width: 35.w,
                        backgroundColor: AppColors.neutral200,
                        iconSize: 14,
                        radius: 4,
                        iconColor: AppColors.neutral800,
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        child: Text(
                          '$quantity',
                          style: AppTextStyles.headingH3SemiBold.copyWith(color: AppColors.neutral800),
                        ),
                      ),
                      OrderIconButton(
                        onPressed: () {
                          setState(() {
                            quantity++;
                          });
                        },
                        icon: HugeIcons.strokeRoundedAdd01,
                        height: 35.h,
                        width: 35.w,
                        backgroundColor: AppColors.primary,
                        iconSize: 14,
                        radius: 4,
                        iconColor: AppColors.neutral50,
                      ),
                    ],
                  ),


                ],
              ),
            ),
            SizedBox(width: 20.w,),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Additions to order",style: AppTextStyles.bodyRegularMedium,),
                    GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: HugeIcon(
                    icon:
                      HugeIcons.strokeRoundedCancel01,
                      size: 24.sp,
                      color: AppColors.neutral800,
                                         )),
                  ],
                ),
                Spacer(),
                GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 7.sp,
                         // crossAxisSpacing: 4.w,
                         // mainAxisSpacing: 4.h,
                      ),
                      itemCount: availableAdditions.length,
                      itemBuilder: (context, index) {
                        final addition = availableAdditions[index];
                        final isSelected = selectedAdditions.contains(addition);
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              if (isSelected) {
                                selectedAdditions.remove(addition);
                              } else {
                                selectedAdditions.add(addition);
                              }
                            });
                          },
                          child:additionOptionTile(isSelected: isSelected,onSelect: (value) {
                            setState(() {
                              if (value == true) {
                                selectedAdditions.add(addition);
                              } else {
                                selectedAdditions.remove(addition);
                              }
                            });
                          },addition: addition
                          )

                        );
                      },
                    ),
                Spacer(),

                    // Notes section
                    Text(
                      'Notes',
                      style: AppTextStyles.bodyRegularSemiBold,
                    ),
                Spacer(),
                Container(
                  height: 117.h,
                  child: TextField(
                    controller: notesController,
                    maxLines: null,
                    expands: true,
                    cursorColor: AppColors.neutral500,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: InputDecoration(
                      hintText: 'Add special note...',
                      hintStyle: AppTextStyles.captionLabelRegular
                          .copyWith(color: AppColors.neutral400),
                      filled: true,
                      fillColor: AppColors.neutral50,
                      contentPadding: EdgeInsets.all(16.sp),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: AppColors.neutral300,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: AppColors.neutral300,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: AppColors.neutral400,
                          width: 2,
                        ),
                      ),
                    ),
                    style: AppTextStyles.bodySmallRegular.copyWith(
                      color: AppColors.neutral800,
                    ),
                  ),
                ),

                Spacer(),
                CustomSharedButton(
                  label: 'Add to Bucket',
                  onPressed: () {
                    final orderItem = OrderItem(
                      product: widget.product,
                      quantity: quantity,
                      selectedAdditions: selectedAdditions,
                      notes: notesController.text,
                    );
                    widget.onAddToOrder(orderItem);
                    Navigator.pop(context);
                  },
                  width: double.infinity,
                  height: 48.h,
                  backgroundColor: AppColors.primary,
                  textColor: Colors.white,
                ),
              ],
            ))
          ],
        )
      ),
    );
  }
  Widget additionOptionTile({
    required bool isSelected,
    required String addition,
    required Function(bool?) onSelect,
  }) {
    return Row(
      children: [
        Checkbox(
          value: isSelected,
          onChanged: onSelect,
          shape: const CircleBorder(),
          side: BorderSide(
            color: isSelected ? AppColors.primary : AppColors.neutral400,
            width: 1,
          ),
          fillColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.selected)) {
              return AppColors.primary;
            }
            return Colors.white;
          }),
        ),
        Expanded(
          child: Text(
            addition,
            style: AppTextStyles.bodySmallRegular.copyWith(
              color:
                   AppColors.neutral600
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

}
