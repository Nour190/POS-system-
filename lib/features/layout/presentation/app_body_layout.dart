import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_system/core/presentation/shared/widgets/custom_appbar.dart';
import 'package:pos_system/core/presentation/shared/widgets/left_side_nav.dart';
import 'package:pos_system/features/home/presentation/cubit/order_cubit.dart';
import 'package:pos_system/features/home/presentation/pages/pos_home_page.dart';
import 'package:pos_system/features/home/presentation/widgets/order/order_summary_panel.dart';
import 'package:pos_system/features/layout/cubit/app_body_layout_cubit.dart';
import 'package:pos_system/features/orders/presentation/pages/orders_page.dart';

class AppBodyLayout extends StatelessWidget {
  const AppBodyLayout({Key? key}) : super(key: key);

  Widget _buildBodySection(int navIndex) {
    switch (navIndex) {
      case 0:
        return const PosHomePage();
      case 1:
        return const Center(
          child: Text('Tables Section'),
        );
      case 2:
        return const OrdersPage();
      case 3:
        return const Center(
          child: Text('Settings Section'),
        );
      default:
        return const PosHomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AppBodyLayoutCubit()),
        BlocProvider(create: (context) => OrderCubit()),
      ],
      child: BlocBuilder<AppBodyLayoutCubit, AppBodyLayoutState>(
        builder: (context, state) {
          return Scaffold(
            body: Row(
              children: [
                // Top AppBar
                LeftSideNav(
                  onNavItemTap: (index) {
                    context.read<AppBodyLayoutCubit>().changeBodySection(index);
                  },
                ),
                // Main content area
                Expanded(
                  flex: 4, // Adjusted flex to balance with right panel
                  child: Column(
                    children: [
                      CustomAppBar(
                        title: state.selectedNavIndex == 0
                            ? 'Home'
                            : state.selectedNavIndex == 1
                            ? 'Tables'
                            : state.selectedNavIndex == 2
                            ? 'Orders'
                            : 'Settings',
                      ),
                      // Body section
                      Expanded(
                        child: _buildBodySection(state.selectedNavIndex),
                      ),
                    ],
                  ),
                ),
                if (state.selectedNavIndex == 0)
                  const Expanded(
                    flex: 2,
                    child: OrderSummaryPanel(),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
