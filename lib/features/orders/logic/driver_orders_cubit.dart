import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/order_model.dart';
import '../model/order_status.dart';
import 'driver_orders_state.dart';

class DriverOrdersCubit extends Cubit<DriverOrdersState> {
  DriverOrdersCubit() : super(const DriverOrdersInitial());

  OrderModel? _currentOrder;
  OrderModel? _upcomingOrder;
  final List<OrderModel> _historyOrders = [];

  /// ================== تحميل مبدئي (API لاحقًا)
  void load() {
    emit(
      DriverOrdersIdle(
        historyOrders: List.from(_historyOrders),
      ),
    );
  }

  /// ================== بدء رحلة جديدة
  void startOrder(OrderModel order) {
    if (_currentOrder != null) return;

    _currentOrder = order.copyWith(
      status: OrderStatus.onTheWay,
    );

    emit(
      DriverOrdersActive(
        currentOrder: _currentOrder!,
        upcomingOrder: _upcomingOrder,
        historyOrders: List.from(_historyOrders),
      ),
    );
  }

  /// ================== الانتقال للمرحلة التالية
  void nextStep() {
    if (_currentOrder == null) return;

    final nextStatus = _currentOrder!.status.next;
    if (nextStatus == null) return;

    _currentOrder = _currentOrder!.copyWith(status: nextStatus);

    if (_currentOrder!.status == OrderStatus.completed) {
      final completedOrder = _currentOrder!.copyWith(
        completedAt: DateTime.now(),
      );
      _historyOrders.insert(0, completedOrder);
      _currentOrder = null;

      emit(
        DriverOrdersIdle(
          historyOrders: List.from(_historyOrders),
        ),
      );
    } else {
      emit(
        DriverOrdersActive(
          currentOrder: _currentOrder!,
          upcomingOrder: _upcomingOrder,
          historyOrders: List.from(_historyOrders),
        ),
      );
    }
  }

  /// ================== إلغاء الرحلة
  void cancelCurrentOrder() {
    _currentOrder = null;

    emit(
      DriverOrdersIdle(
        historyOrders: List.from(_historyOrders),
      ),
    );
  }
}
