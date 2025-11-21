import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_system/features/orders/domain/models/order_history_model.dart';
import 'package:pos_system/features/orders/presentation/manager/orders_cubit.dart';

class OrderListTable extends StatelessWidget {
  const OrderListTable({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        // Filter orders based on the selected tab
        final filteredOrders = state.orders.where((order) {
          if (state.filter == OrderFilter.active) {
            return order.status == OrderStatus.preparing ||
                order.status == OrderStatus.hold;
          } else {
            return order.status == OrderStatus.completed ||
                order.status == OrderStatus.canceled;
          }
        }).toList();

        return Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.black12)),
              ),
              child: Row(
                children: const [
                  Expanded(flex: 1, child: Text('#', style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('Date', style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('Time', style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('Order Type', style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('Order Status', style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text('Total Payment', style: TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(flex: 1, child: Text('Details', style: TextStyle(fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            // List
            Expanded(
              child: ListView.separated(
                itemCount: filteredOrders.length,
                separatorBuilder: (context, index) => const Divider(height: 1, color: Colors.black12),
                itemBuilder: (context, index) {
                  final order = filteredOrders[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                    child: Row(
                      children: [
                        Expanded(flex: 1, child: Text(order.id, style: const TextStyle(color: Colors.black87))),
                        Expanded(flex: 2, child: Text(order.date, style: const TextStyle(color: Colors.black87))),
                        Expanded(flex: 2, child: Text(order.time, style: const TextStyle(color: Colors.black87))),
                        Expanded(flex: 2, child: Text(order.orderType, style: const TextStyle(color: Colors.black87))),
                        Expanded(
                          flex: 2,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: _buildStatusBadge(order.status),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            order.totalPayment.toStringAsFixed(2),
                            style: const TextStyle(color: Colors.black87),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: InkWell(
                            onTap: () {},
                            child: const Text(
                              'Detail',
                              style: TextStyle(
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStatusBadge(OrderStatus status) {
    Color bgColor;
    Color textColor;
    String text;

    switch (status) {
      case OrderStatus.completed:
        bgColor = const Color(0xFFDCFCE7); // Green-100
        textColor = const Color(0xFF166534); // Green-800
        text = 'Completed';
        break;
      case OrderStatus.hold:
        bgColor = const Color(0xFFFEF9C3); // Yellow-100
        textColor = const Color(0xFF854D0E); // Yellow-800
        text = 'Hold';
        break;
      case OrderStatus.canceled:
        bgColor = const Color(0xFFFEE2E2); // Red-100
        textColor = const Color(0xFF991B1B); // Red-800
        text = 'Canceled';
        break;
      case OrderStatus.preparing:
        bgColor = const Color(0xFFDBEAFE); // Blue-100
        textColor = const Color(0xFF1E40AF); // Blue-800
        text = 'Preparing';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
