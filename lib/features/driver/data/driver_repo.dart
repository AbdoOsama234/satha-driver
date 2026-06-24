import '../models/driver_model.dart';
import '../../orders/model/order_model.dart';
import '../../orders/model/order_status.dart';

class DriverRepo {
  Future<OrderModel?> fetchActiveOrder() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return OrderModel(
      id: 'ORD-001',
      pickup: 'شارع الملك فهد',
      dropoff: 'طريق الدائري',
      price: '180 ر.س',
      status: OrderStatus.assigned,
      createdAt: DateTime.now(),
    );
  }

  Future<List<OrderModel>> fetchHistory() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return const [];
  }

  Future<Driver> registerDriver(Driver driver) async {
    // Simulate API registration
    await Future.delayed(const Duration(seconds: 2));
    return driver.copyWith(isOnline: false);
  }

  Future<OrderModel> updateOrderStatus(OrderModel order) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final next = _next(order.status);
    return order.copyWith(
      status: next,
      completedAt: next == OrderStatus.completed
          ? DateTime.now()
          : order.completedAt,
    );
  }

  OrderStatus _next(OrderStatus s) {
    switch (s) {
      case OrderStatus.assigned:
        return OrderStatus.onTheWay;
      case OrderStatus.onTheWay:
        return OrderStatus.arrived;
      case OrderStatus.arrived:
        return OrderStatus.pickupPhotos;
      case OrderStatus.pickupPhotos:
        return OrderStatus.loading;
      case OrderStatus.loading:
        return OrderStatus.delivered;
      case OrderStatus.delivered:
        return OrderStatus.deliveryPhotos;
      case OrderStatus.deliveryPhotos:
        return OrderStatus.completed;
      case OrderStatus.completed:
        return OrderStatus.completed;
    }
  }
}
