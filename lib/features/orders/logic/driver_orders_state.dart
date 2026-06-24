import 'package:flutter/foundation.dart';
import '../model/order_model.dart';

@immutable
sealed class DriverOrdersState {
  const DriverOrdersState();
}

/// ================== App لسه فاتح
class DriverOrdersInitial extends DriverOrdersState {
  const DriverOrdersInitial();
}

/// ================== في رحلة حالية
class DriverOrdersActive extends DriverOrdersState {
  final OrderModel currentOrder;
  final OrderModel? upcomingOrder;
  final List<OrderModel> historyOrders;

  const DriverOrdersActive({
    required this.currentOrder,
    this.upcomingOrder,
    required this.historyOrders,
  });
}

/// ================== مفيش رحلة حالية
class DriverOrdersIdle extends DriverOrdersState {
  final List<OrderModel> historyOrders;

  const DriverOrdersIdle({
    required this.historyOrders,
  });
}
