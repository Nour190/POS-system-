import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import 'package:pos_system/features/home/presentation/models/product_model.dart';

/// Product card widget for displaying products in grid
class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onTap;

  const ProductCard({
    Key? key,
    required this.product,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.lightSurface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: AppColors.lightBorder,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product image
            Padding(
              padding: EdgeInsets.only(top: 8.0.h,left: 8.w,right: 8.w),
              child: ClipRRect(
                borderRadius: BorderRadius.all(
                  Radius.circular(16.r),
                ),
                child: Container(
                  height: 120.h,
                  width: double.infinity,
                  color: AppColors.neutral200,
                  child: Center(
                    child: Image.network(
                      product.imageUrl,
                      fit: BoxFit.fill,
                      width: 90.w,
                      height: 90.h,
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
                ),
              ),
            ),
            // Product details
            Padding(
              padding: EdgeInsets.all(8.sp),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product name
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmallMedium,
                  ),
                  SizedBox(height: 5.h),
                  // Category badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6.w,
                          vertical: 2.h,
                        ),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(product.category),
                          borderRadius: BorderRadius.circular(18.r),
                        ),
                        child: Center(
                          child: Text(
                            textAlign: TextAlign.center,
                            product.category,
                            style: AppTextStyles.captionLabelRegular.copyWith(
                              color: _getCategoryTextColor(product.category),
                              height: 1.sp
                            ),
                          ),
                        ),
                      ),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: AppTextStyles.bodyRegularMedium.copyWith(
                          color: AppColors.neutral900,
                        ),
                      ),
                    ],
                  ), // Price

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }


  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'burger':
        return AppColors.yellow100;
      case 'pizza':
        return AppColors.orange100;//..
      case 'drink':
        return AppColors.purple100;
      case 'dessert':
        return AppColors.cyan100;
      case 'appetizer':
        return AppColors.red100;
      default:
        return AppColors.gray100;
    }
  }

  Color _getCategoryTextColor(String category) {
    switch (category.toLowerCase()) {
      case 'burger':
        return AppColors.yellow500;
      case 'pizza':
        return AppColors.orange500;//..
      case 'drink':
        return AppColors.purple500;
      case 'dessert':
        return AppColors.cyan500;
      case 'appetizer':
        return AppColors.red500;
      default:
        return AppColors.gray500;
    }
  }
}
