import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_system/features/orders/presentation/manager/orders_cubit.dart';
import 'package:pos_system/features/orders/presentation/widgets/order_filter_toggle.dart';
import 'package:pos_system/features/orders/presentation/widgets/order_list_table.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const OrderFilterToggle(),
              const SizedBox(height: 24),
              const Expanded(
                child: OrderListTable(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
