import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../driver/view/capture_images_view.dart';
import '../logic/driver_orders_cubit.dart';
import '../logic/driver_orders_state.dart';
import '../model/order_model.dart';
import '../model/order_status.dart';

class OrderView extends StatelessWidget {
  const OrderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'الطلبات',
          style: TextStyle(
            color: AppColors.textMain,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<DriverOrdersCubit, DriverOrdersState>(
        builder: (context, state) {
          final history = switch (state) {
            DriverOrdersActive s => s.historyOrders,
            DriverOrdersIdle s => s.historyOrders,
            _ => <OrderModel>[],
          };

          /// ===== لو الصفحة كلها فاضية =====
          if (state is! DriverOrdersActive && history.isEmpty) {
            return _EmptyOrdersView();
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              /// ===== الرحلة الحالية =====
              if (state is DriverOrdersActive) ...[
                const Text(
                  'الرحلة الحالية',
                  style: TextStyle(
                    color: AppColors.textMain,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                _CurrentOrderCard(
                  order: state.currentOrder,
                  onNext: () =>
                      context.read<DriverOrdersCubit>().nextStep(),
                ),
              ] else ...[
                _EmptyOrdersView(),
              ],

              const SizedBox(height: 28),

              /// ===== الطلبات السابقة =====
              const Text(
                'الطلبات السابقة',
                style: TextStyle(
                  color: AppColors.textMain,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              if (history.isEmpty)
                _EmptyOrdersView()
              else
                ...history.map(
                      (o) => _HistoryOrderCard(order: o),
                ),
            ],
          );
        },
      ),
    );
  }

}

/* ================= CURRENT ORDER CARD ================= */

class _CurrentOrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onNext;

  const _CurrentOrderCard({
    required this.order,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(order: order),
          const SizedBox(height: 20),
          _ProgressTracker(status: order.status),
          const SizedBox(height: 20),
          _RouteInfo(order: order),
          const SizedBox(height: 20),
          _ActionButton(
            order: order,
            onNext: () => _handleNext(context),
          ),
        ],
      ),
    );
  }

  Future<void> _handleNext(BuildContext context) async {
    if (order.status.requiresPhotos) {
      final title = order.status == OrderStatus.pickupPhotos
          ? 'تصوير السيارة قبل الاستلام'
          : 'تصوير السيارة بعد التسليم';

      final ok = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CaptureImagesView(title: title),
        ),
      );

      if (ok == true) onNext();
      return;
    }

    onNext();
  }
}

/* ================= HEADER ================= */

class _Header extends StatelessWidget {
  final OrderModel order;
  const _Header({required this.order});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            order.status.title,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
        const Spacer(),
        Text(
          'طلب #${order.id}',
          style: const TextStyle(
            color: AppColors.textSub,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

/* ================= PROGRESS TRACKER ================= */

class _ProgressTracker extends StatelessWidget {
  final OrderStatus status;
  const _ProgressTracker({required this.status});

  @override
  Widget build(BuildContext context) {
    final steps = const [
      ('تم التعيين', OrderStatus.assigned),
      ('في الطريق', OrderStatus.onTheWay),
      ('تم التسليم', OrderStatus.delivered),
    ];

    return Row(
      children: List.generate(steps.length, (i) {
        final active = status.index >= steps[i].$2.index;

        return Expanded(
          child: Row(
            children: [
              Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: active ? 14 : 10,
                    height: active ? 14 : 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active
                          ? AppColors.primary
                          : Colors.white24,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    steps[i].$1,
                    style: TextStyle(
                      fontSize: 11,
                      color: active
                          ? AppColors.textMain
                          : AppColors.textSub,
                    ),
                  ),
                ],
              ),
              if (i != steps.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    margin:
                    const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: status.index >=
                          steps[i + 1].$2.index
                          ? AppColors.primary
                          : Colors.white24,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}

/* ================= ROUTE INFO ================= */

class _RouteInfo extends StatelessWidget {
  final OrderModel order;
  const _RouteInfo({required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _row('📍 موقع الاستلام', order.pickup),
        _row('🏁 موقع التسليم', order.dropoff),
        _row('⏱ المدة المتوقعة', '5 ساعات 25 دقيقة'),
      ],
    );
  }

  Widget _row(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              k,
              style: const TextStyle(
                color: AppColors.textSub,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              v,
              style: const TextStyle(
                color: AppColors.textMain,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= ACTION BUTTON ================= */

class _ActionButton extends StatelessWidget {
  final OrderModel order;
  final VoidCallback onNext;

  const _ActionButton({
    required this.order,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          onPressed: order.status.next == null ? null : onNext,
          child: Text(
            order.status.actionText,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}

/* ================= HISTORY CARD ================= */

class _HistoryOrderCard extends StatelessWidget {
  final OrderModel order;

  const _HistoryOrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ===== HEADER =====
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "مكتمل",
                  style: TextStyle(
                    color: Colors.greenAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                "طلب #${order.id}",
                style: const TextStyle(
                  color: AppColors.textSub,
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// ===== ROUTE INFO =====
          Row(
            children: [
              const Icon(
                Icons.my_location,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  order.pickup,
                  style: const TextStyle(
                    color: AppColors.textMain,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          Row(
            children: [
              const Icon(
                Icons.flag,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  order.dropoff,
                  style: const TextStyle(
                    color: AppColors.textSub,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          /// ===== FOOTER =====
          Row(
            children: [
              const Icon(
                Icons.payments,
                color: AppColors.primary,
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                order.price,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  "عرض التفاصيل",
                  style: TextStyle(
                    color: AppColors.textSub,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
class _EmptyOrdersView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment_outlined,
            size: 80,
            color: AppColors.primary.withOpacity(0.6),
          ),
          const SizedBox(height: 16),
          const Text(
            "لا توجد طلبات حاليه",
            style: TextStyle(
              color: AppColors.textMain,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "عند استلام طلبات جديدة ستظهر هنا تلقائيًا",
            style: TextStyle(
              color: AppColors.textSub,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
