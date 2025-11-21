import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_system/features/home/presentation/models/product_model.dart';

enum OrderType { dineIn, takeaway }

class OrderState {
  final List<OrderItem> orderItems;
  final OrderType orderType;

  OrderState({
    this.orderItems = const [],
    this.orderType = OrderType.dineIn,
  });

  OrderState copyWith({
    List<OrderItem>? orderItems,
    OrderType? orderType,
  }) {
    return OrderState(
      orderItems: orderItems ?? this.orderItems,
      orderType: orderType ?? this.orderType,
    );
  }
}

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderState());

  void updateOrderType(OrderType type) {
    emit(state.copyWith(orderType: type));
  }

  void addItem(OrderItem newItem) {
    final currentItems = List<OrderItem>.from(state.orderItems);
    final existingIndex = currentItems.indexWhere(
          (item) => item.product.id == newItem.product.id,
    );

    if (existingIndex >= 0) {
      // If item exists, update it (or you could increment quantity)
      // For now, replacing it as per original logic
      currentItems[existingIndex] = newItem;
    } else {
      currentItems.add(newItem);
    }
    emit(state.copyWith(orderItems: currentItems));
  }

  void updateQuantity(int index, int quantity) {
    final currentItems = List<OrderItem>.from(state.orderItems);
    if (index >= 0 && index < currentItems.length) {
      currentItems[index].quantity = quantity;
      emit(state.copyWith(orderItems: currentItems));
    }
  }

  void removeItem(int index) {
    final currentItems = List<OrderItem>.from(state.orderItems);
    if (index >= 0 && index < currentItems.length) {
      currentItems.removeAt(index);
      emit(state.copyWith(orderItems: currentItems));
    }
  }
}
