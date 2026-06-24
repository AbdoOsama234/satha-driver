import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../orders/logic/driver_orders_cubit.dart';
import '../../orders/logic/driver_orders_state.dart';
import '../../orders/model/order_model.dart';

class EarningsView extends StatelessWidget {
  const EarningsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'الأرباح',
          style: TextStyle(
            color: AppColors.textMain,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<DriverOrdersCubit, DriverOrdersState>(
        builder: (context, state) {
          final orders = switch (state) {
            DriverOrdersActive s => s.historyOrders,
            DriverOrdersIdle s => s.historyOrders,
            _ => <OrderModel>[],
          };
          final now = DateTime.now();
          final todayOrders = orders
              .where((o) => _isSameDay(_orderDate(o), now))
              .toList();
          final weekOrders = orders
              .where((o) => _isSameWeek(_orderDate(o), now))
              .toList();
          final monthOrders = orders
              .where((o) => _isSameMonth(_orderDate(o), now))
              .toList();

          final todayTotal = _sumOrders(todayOrders);
          final weekTotal = _sumOrders(weekOrders);
          final monthTotal = _sumOrders(monthOrders);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _TotalEarningsCard(orders: orders),

              const SizedBox(height: 16),

              _TodayTargetCard(orders: todayOrders),

              const SizedBox(height: 16),

              _QuickStatsRow(
                todayTotal: todayTotal,
                weekTotal: weekTotal,
                monthTotal: monthTotal,
              ),

              const SizedBox(height: 24),

              const Text(
                "الرحلات المكتملة",
                style: TextStyle(
                  color: AppColors.textMain,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              if (orders.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.only(top: 40),
                    child: Text(
                      "لا توجد أرباح حتى الآن",
                      style: TextStyle(color: AppColors.textSub),
                    ),
                  ),
                )
              else
                ...orders.map((o) => _EarningTripCard(order: o)),
            ],
          );
        },
      ),
    );
  }
}

/* ================= حساب الأرباح ================= */

double _parsePrice(String price) {
  return double.tryParse(price.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
}

DateTime _orderDate(OrderModel order) {
  return order.completedAt ?? order.createdAt;
}

DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

DateTime _startOfWeek(DateTime d) {
  final date = _dateOnly(d);
  return date.subtract(Duration(days: date.weekday - DateTime.saturday));
}

bool _isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

bool _isSameWeek(DateTime a, DateTime b) {
  return _startOfWeek(a) == _startOfWeek(b);
}

bool _isSameMonth(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month;
}

double _sumOrders(Iterable<OrderModel> orders) {
  return orders.fold<double>(0, (sum, o) => sum + _parsePrice(o.price));
}

/* ================= TOTAL EARNINGS CARD ================= */

class _TotalEarningsCard extends StatelessWidget {
  final List<OrderModel> orders;

  const _TotalEarningsCard({required this.orders});

  @override
  Widget build(BuildContext context) {
    final total = orders.fold<double>(
      0,
          (sum, o) => sum + _parsePrice(o.price),
    );

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "إجمالي الأرباح",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 6),
          Text(
            "${total.toStringAsFixed(2)} ر.س",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= TODAY TARGET CARD ================= */

class _TodayTargetCard extends StatelessWidget {
  final List<OrderModel> orders;

  const _TodayTargetCard({required this.orders});

  @override
  Widget build(BuildContext context) {
    final todayTrips = orders.length;

    final todayTotal = orders.fold<double>(
      0,
          (sum, o) => sum + _parsePrice(o.price),
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "هدف اليوم 🎯",
            style: TextStyle(
              color: AppColors.textMain,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _TargetMiniCard(
                  title: "عدد الرحلات",
                  value: "$todayTrips رحلة",
                  icon: Icons.local_shipping,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TargetMiniCard(
                  title: "إجمالي اليوم",
                  value: "${todayTotal.toStringAsFixed(2)} ر.س",
                  icon: Icons.payments,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TargetMiniCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _TargetMiniCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textSub,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textMain,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= QUICK STATS ================= */

class _QuickStatsRow extends StatelessWidget {
  final double todayTotal;
  final double weekTotal;
  final double monthTotal;

  const _QuickStatsRow({
    required this.todayTotal,
    required this.weekTotal,
    required this.monthTotal,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _MiniStatCard(
            title: "اليوم",
            value: "${todayTotal.toStringAsFixed(2)} ر.س",
            icon: Icons.today,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MiniStatCard(
            title: "الأسبوع",
            value: "${weekTotal.toStringAsFixed(2)} ر.س",
            icon: Icons.date_range,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MiniStatCard(
            title: "الشهر",
            value: "${monthTotal.toStringAsFixed(2)} ر.س",
            icon: Icons.calendar_month,
          ),
        ),
      ],
    );
  }
}

class _MiniStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _MiniStatCard({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(height: 8),
          Text(title,
              style:
              const TextStyle(color: AppColors.textSub, fontSize: 12)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textMain,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= TRIP EARNING CARD ================= */

class _EarningTripCard extends StatelessWidget {
  final OrderModel order;

  const _EarningTripCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.local_shipping,
                color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${order.pickup} → ${order.dropoff}",
                  style: const TextStyle(
                    color: AppColors.textMain,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "رقم الطلب #${order.id}",
                  style: const TextStyle(
                    color: AppColors.textSub,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            order.price,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
