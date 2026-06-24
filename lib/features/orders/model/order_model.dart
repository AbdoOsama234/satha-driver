import 'order_status.dart';

class OrderModel {
  final String id;
  final String pickup;
  final String dropoff;
  final String price;
  final OrderStatus status;
  final DateTime createdAt;
  final DateTime? completedAt;

  const OrderModel({
    required this.id,
    required this.pickup,
    required this.dropoff,
    required this.price,
    required this.status,
    required this.createdAt,
    this.completedAt,
  });

  OrderModel copyWith({
    OrderStatus? status,
    DateTime? createdAt,
    DateTime? completedAt,
  }) {
    return OrderModel(
      id: id,
      pickup: pickup,
      dropoff: dropoff,
      price: price,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }
}
