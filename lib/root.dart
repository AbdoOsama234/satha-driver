import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import 'core/constants/app_colors.dart';
import 'features/driver/view/driver_home_view.dart';
import 'features/earnings/view/earnings_view.dart';
import 'features/orders/view/order_view.dart';
import 'features/profile/view/driver_profile_view.dart';

class DriverRootView extends StatefulWidget {
  const DriverRootView({super.key});

  @override
  State<DriverRootView> createState() => _DriverRootViewState();
}

class _DriverRootViewState extends State<DriverRootView> {
  int _currentIndex = 0;

  Color get _bg => Colors.black;
  Color get _inactive => Colors.white38;

  final List<Widget> _pages = const [
    DriverHomeView(),
    OrderView(),
    EarningsView(),
    DriverProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      extendBody: true,

      /// ================= BODY =================
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      /// ================= GLASS BOTTOM BAR =================
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(26),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(26),
                border: Border.all(
                  color: Colors.white.withOpacity(0.12),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: SalomonBottomBar(
                currentIndex: _currentIndex,
                onTap: (i) {
                  setState(() => _currentIndex = i);
                },

                selectedItemColor: AppColors.primary,
                unselectedItemColor: _inactive,

                items: [
                  SalomonBottomBarItem(
                    icon: const Icon(Icons.home_rounded),
                    title: const Text("الرئيسية"),
                  ),
                  SalomonBottomBarItem(
                    icon: const Icon(Icons.list_alt_rounded),
                    title: const Text("الطلبات"),
                  ),
                  SalomonBottomBarItem(
                    icon: const Icon(Icons.payments_rounded),
                    title: const Text("الأرباح"),
                  ),
                  SalomonBottomBarItem(
                    icon: const Icon(Icons.person_rounded),
                    title: const Text("الحساب"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
