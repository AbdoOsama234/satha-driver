import '../models/driver_model.dart';
import '../../orders/model/order_model.dart';

/// Sealed class hierarchy for DriverCubit state.
/// Each subclass represents a distinct phase of the driver lifecycle.
sealed class DriverState {
  const DriverState();
}

/// No driver session yet (app just launched / logged out).
class DriverInitial extends DriverState {
  const DriverInitial();
}

/// Async operation in progress (registration, loading orders, …).
class DriverLoading extends DriverState {
  const DriverLoading();
}

/// Driver is authenticated – all runtime data lives here.
class DriverAuthenticated extends DriverState {
  final Driver driver;
  final bool isOnline;
  final OrderModel? activeOrder;
  final List<OrderModel> historyOrders;
  final bool isOrderLoading;

  const DriverAuthenticated({
    required this.driver,
    this.isOnline = false,
    this.activeOrder,
    this.historyOrders = const [],
    this.isOrderLoading = false,
  });

  DriverAuthenticated copyWith({
    Driver? driver,
    bool? isOnline,
    OrderModel? activeOrder,
    bool clearActiveOrder = false,
    List<OrderModel>? historyOrders,
    bool? isOrderLoading,
  }) {
    return DriverAuthenticated(
      driver: driver ?? this.driver,
      isOnline: isOnline ?? this.isOnline,
      activeOrder: clearActiveOrder ? null : (activeOrder ?? this.activeOrder),
      historyOrders: historyOrders ?? this.historyOrders,
      isOrderLoading: isOrderLoading ?? this.isOrderLoading,
    );
  }
}

/// Something went wrong.
class DriverError extends DriverState {
  final String message;
  const DriverError(this.message);
}
