import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_system/features/orders/domain/models/order_history_model.dart';

enum OrderFilter { active, completed }

class OrdersState {
  final OrderFilter filter;
  final List<OrderHistoryModel> orders;

  OrdersState({required this.filter, required this.orders});
}

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit()
      : super(OrdersState(filter: OrderFilter.active, orders: [])) {
    _loadMockData();
  }

  void setFilter(OrderFilter filter) {
    emit(OrdersState(filter: filter, orders: state.orders));
  }

  void _loadMockData() {
    final allOrders = [
      OrderHistoryModel(
        id: '001',
        date: '27/10/2025',
        time: '11:30 AM',
        orderType: 'Dine in',
        status: OrderStatus.completed,
        totalPayment: 1575.25,
      ),
      OrderHistoryModel(
        id: '002',
        date: '27/10/2025',
        time: '12:00 PM',
        orderType: 'Takeout',
        status: OrderStatus.hold,
        totalPayment: 2045.50,
      ),
      OrderHistoryModel(
        id: '003',
        date: '27/10/2025',
        time: '12:30 PM',
        orderType: 'Delivery',
        status: OrderStatus.hold,
        totalPayment: 3120.75,
      ),
      OrderHistoryModel(
        id: '004',
        date: '27/10/2025',
        time: '1:00 PM',
        orderType: 'Dine in',
        status: OrderStatus.completed,
        totalPayment: 0.00,
      ),
      OrderHistoryModel(
        id: '005',
        date: '27/10/2025',
        time: '1:30 PM',
        orderType: 'Takeout',
        status: OrderStatus.canceled,
        totalPayment: 1250.00,
      ),
      OrderHistoryModel(
        id: '006',
        date: '27/10/2025',
        time: '2:00 PM',
        orderType: 'Delivery',
        status: OrderStatus.preparing,
        totalPayment: 2400.80,
      ),
      OrderHistoryModel(
        id: '007',
        date: '27/10/2025',
        time: '2:30 PM',
        orderType: 'Dine in',
        status: OrderStatus.completed,
        totalPayment: 1800.65,
      ),
      OrderHistoryModel(
        id: '008',
        date: '28/10/2025',
        time: '3:00 PM',
        orderType: 'Takeout',
        status: OrderStatus.canceled,
        totalPayment: 950.00,
      ),
      OrderHistoryModel(
        id: '009',
        date: '29/10/2025',
        time: '1:15 PM',
        orderType: 'Dine in',
        status: OrderStatus.completed,
        totalPayment: 2200.40,
      ),
      OrderHistoryModel(
        id: '010',
        date: '30/10/2025',
        time: '6:45 PM',
        orderType: 'Delivery',
        status: OrderStatus.completed,
        totalPayment: 1350.30,
      ),
      OrderHistoryModel(
        id: '011',
        date: '31/10/2025',
        time: '12:00 PM',
        orderType: 'Dine in',
        status: OrderStatus.completed,
        totalPayment: 1500.00,
      ),
      OrderHistoryModel(
        id: '012',
        date: '01/11/2025',
        time: '8:00 PM',
        orderType: 'Takeout',
        status: OrderStatus.completed,
        totalPayment: 1100.75,
      ),
    ];
    emit(OrdersState(filter: OrderFilter.active, orders: allOrders));
  }
}
