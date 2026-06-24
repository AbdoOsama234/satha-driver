import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/pref_helper.dart';
import '../../orders/model/order_status.dart';
import '../data/driver_repo.dart';
import '../models/driver_model.dart';
import '../view/capture_images_view.dart';
import 'driver_state.dart';

class DriverCubit extends Cubit<DriverState> {
  final DriverRepo repo;

  DriverCubit(this.repo) : super(const DriverInitial());

  // ───────────── Registration ─────────────

  Future<void> registerDriver(Driver driver) async {
    emit(const DriverLoading());
    try {
      final registered = await repo.registerDriver(driver);
      await PrefHelper.saveDriver(registered);
      emit(DriverAuthenticated(driver: registered));
    } catch (e) {
      emit(DriverError(e.toString()));
    }
  }

  // ───────────── Orders ─────────────

  Future<void> load() async {
    final current = state;
    if (current is! DriverAuthenticated) return;

    emit(current.copyWith(isOrderLoading: true));
    final order = await repo.fetchActiveOrder();
    final history = await repo.fetchHistory();
    emit(
      current.copyWith(
        activeOrder: order,
        historyOrders: history,
        isOrderLoading: false,
      ),
    );
  }

  void toggleOnline(bool v) {
    final current = state;
    if (current is! DriverAuthenticated) return;
    emit(current.copyWith(isOnline: v));
  }

  Future<void> nextStep(BuildContext context) async {
    final current = state;
    if (current is! DriverAuthenticated) return;

    final order = current.activeOrder;
    if (order == null) return;

    // Capture images step
    if (order.status == OrderStatus.pickupPhotos ||
        order.status == OrderStatus.deliveryPhotos) {
      final images = await Navigator.push<List<String>>(
        context,
        MaterialPageRoute(builder: (_) => const CaptureImagesView(title: '')),
      );
      if (images == null || images.isEmpty) return;
    }

    emit(current.copyWith(isOrderLoading: true));
    final updated = await repo.updateOrderStatus(order);

    if (updated.status == OrderStatus.completed) {
      emit(
        current.copyWith(
          clearActiveOrder: true,
          historyOrders: [updated, ...current.historyOrders],
          isOrderLoading: false,
        ),
      );
    } else {
      emit(current.copyWith(activeOrder: updated, isOrderLoading: false));
    }
  }
}
