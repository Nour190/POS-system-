
enum OrderStatus { completed, hold, canceled, preparing }

class OrderHistoryModel {
  final String id;
  final String date;
  final String time;
  final String orderType;
  final OrderStatus status;
  final double totalPayment;

  OrderHistoryModel({
    required this.id,
    required this.date,
    required this.time,
    required this.orderType,
    required this.status,
    required this.totalPayment,
  });
}
