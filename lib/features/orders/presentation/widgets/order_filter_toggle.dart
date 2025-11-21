import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pos_system/features/orders/presentation/manager/orders_cubit.dart';

class OrderFilterToggle extends StatelessWidget {
  const OrderFilterToggle({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        return Row(
          children: [
            _buildToggleButton(
              context,
              label: 'Active',
              isSelected: state.filter == OrderFilter.active,
              onTap: () => context.read<OrdersCubit>().setFilter(OrderFilter.active),
            ),
            const SizedBox(width: 12),
            _buildToggleButton(
              context,
              label: 'Completed',
              isSelected: state.filter == OrderFilter.completed,
              onTap: () => context.read<OrdersCubit>().setFilter(OrderFilter.completed),
            ),
          ],
        );
      },
    );
  }

  Widget _buildToggleButton(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(color: Colors.blue, width: 1.5)
              : Border.all(color: Colors.transparent),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.blue : Colors.grey[600],
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
