/// Product model for POS system
class ProductModel {
  final String id;
  final String name;
  final String category;
  final double price;
  final String imageUrl;
  final String? description;

  ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.imageUrl,
    this.description,
  });
}

/// Added additions and notes fields to OrderItem model
class OrderItem {
  final ProductModel product;
  int quantity;
  List<String> selectedAdditions; // List of selected addition names
  String notes;

  OrderItem({
    required this.product,
    this.quantity = 1,
    this.selectedAdditions = const [],
    this.notes = '',
  });

  double get total => product.price * quantity;
}
