import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:pos_system/core/managers/global_cubit.dart';
import 'package:pos_system/core/presentation/shared/widgets/desktop_scroll_behavior.dart';
import 'package:pos_system/core/theme/app_colors.dart';
import 'package:pos_system/core/theme/app_text_styles.dart';
import 'package:pos_system/features/home/presentation/cubit/order_cubit.dart';
import 'package:pos_system/features/home/presentation/models/product_model.dart';
import 'package:pos_system/features/home/presentation/widgets/menu/category_icon_helper.dart';
import 'package:pos_system/features/home/presentation/widgets/menu/item_card.dart';
import 'package:pos_system/features/home/presentation/widgets/menu/item_details_dialog.dart';


class PosHomePage extends StatefulWidget {
  const PosHomePage({super.key});

  @override
  State<PosHomePage> createState() => _PosHomePageState();
}

class _PosHomePageState extends State<PosHomePage> {
  final List<String> categories = [
    'All',
    'Burger',
    'Pizza',
    'Drinks',
    'Dessert',
    'Appetizer',
  ];

  final List<ProductModel> products = [
    ProductModel(
      id: '1',
      name: 'Cheese Burger',
      category: 'Burger',
      price: 4.50,
      imageUrl: 'https://via.placeholder.com/200x200?text=Burger',
      description: 'A hamburger that features a slice of cheese, usually melted, placed on top of a grilled ground beef patty.',
    ),
    ProductModel(
      id: '2',
      name: 'Cheese Burger',
      category: 'Pizza',
      price: 4.50,
      imageUrl: 'https://via.placeholder.com/200x200?text=Pizza',
    ),
    ProductModel(
      id: '3',
      name: 'Cheese Burger',
      category: 'Drinks',
      price: 4.50,
      imageUrl: 'https://via.placeholder.com/200x200?text=Drink',
    ),
    ProductModel(
      id: '4',
      name: 'Cheese Burger',
      category: 'Appetizer',
      price: 4.50,
      imageUrl: 'https://via.placeholder.com/200x200?text=Appetizer',
    ),
  ];

  String selectedCategory = 'All';

  List<ProductModel> get filteredProducts {
    if (selectedCategory == 'All') {
      return products;
    }
    return products.where((p) => p.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final currentProducts = filteredProducts;

    return Scaffold(
      backgroundColor: AppColors.neutral100,
      body: BlocBuilder<GlobalCubit, GlobalState>(
        builder: (context, state) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 4,
                child: Column(
                  children: [
                    // Main content area
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Products section
                            Expanded(
                              flex: 2,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Categories section
                                  Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Categories',
                                        style: AppTextStyles.bodyRegularBold
                                            .copyWith(color: AppColors.neutral950),
                                      ),
                                      SizedBox(height: 16.h),
                                      SizedBox(
                                        height: 120.h,
                                        child: ScrollConfiguration(
                                          behavior: DesktopScrollBehavior(),
                                          child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: categories.length,
                                            itemBuilder: (context, index) {
                                              final isSelected =
                                                  selectedCategory ==
                                                      categories[index];
                                              return GestureDetector(
                                                onTap: () {
                                                  setState(() {
                                                    selectedCategory =
                                                    categories[index];
                                                  });
                                                },
                                                child: Container(
                                                  width: 112.w,
                                                  height: 122.h,
                                                  margin: EdgeInsets.only(
                                                    right: 16.w,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: isSelected
                                                        ? AppColors.blue100
                                                        : Colors.white,
                                                    borderRadius:
                                                    BorderRadius.circular(
                                                      12.r,
                                                    ),
                                                    border: Border.all(
                                                      color: isSelected
                                                          ? AppColors.primary
                                                          : Colors.transparent,
                                                      width: 1,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 8.w,
                                                        top: 8.h,
                                                        bottom: 8.h),
                                                    child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .center,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        Container(
                                                          height: 34.h,
                                                          width: 34.w,
                                                          decoration: BoxDecoration(
                                                            shape: BoxShape.circle,
                                                            color: isSelected
                                                                ? AppColors.primary
                                                                : AppColors.neutral100,
                                                          ),
                                                          child: Center(
                                                            child: HugeIcon(
                                                              icon: CategoryIconHelper.getIcon(
                                                                categories[index],
                                                              ),
                                                              color: isSelected
                                                                  ? Colors.white
                                                                  : AppColors.gray600,
                                                              size: 18.sp,
                                                            ),
                                                          ),
                                                        ),
                                                        SizedBox(height: 16.h),
                                                        Text(
                                                          categories[index],
                                                          textAlign: TextAlign.center,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: (isSelected
                                                              ? AppTextStyles
                                                              .bodyRegularSemiBold
                                                              .copyWith(
                                                            color: AppColors.neutral800,
                                                          )
                                                              : AppTextStyles.bodyRegularRegular)
                                                              .copyWith(
                                                            color: AppColors.neutral800,
                                                          ),
                                                        ),
                                                        // if (index == 0)
                                                        Text(
                                                          '165 item',
                                                          style: AppTextStyles
                                                              .captionLabelRegular
                                                              .copyWith(
                                                            color: AppColors.neutral600,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8.h),
                                  Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                                    child: Divider(
                                      color: AppColors.neutral300,
                                      thickness: 2.sp,
                                    ),
                                  ),
                                  SizedBox(height: 8.h),

                                  // Products grid
                                  Expanded(
                                    child: GridView.builder(
                                      gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 4,
                                        crossAxisSpacing: 8.w,
                                        mainAxisSpacing: 8.h,
                                        childAspectRatio: 0.97.sp,
                                      ),
                                      itemCount: currentProducts.length,
                                      itemBuilder: (context, index) {
                                        final product = currentProducts[index];
                                        return ProductCard(
                                          product: product,
                                          onTap: () {
                                            final orderCubit =
                                            context.read<OrderCubit>();
                                            final existingItem =
                                            orderCubit.state.orderItems.firstWhere(
                                                  (item) =>
                                              item.product.id ==
                                                  product.id,
                                              orElse: () => OrderItem(
                                                product: product,
                                              ),
                                            );

                                            showDialog(
                                              context: context,
                                              builder: (context) =>
                                                  ItemDetailModal(
                                                    product: product,
                                                    existingItem: orderCubit.state.orderItems.contains(existingItem)
                                                        ? existingItem
                                                        : null,
                                                    onAddToOrder: (item) {
                                                      orderCubit.addItem(item);
                                                    },
                                                  ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
