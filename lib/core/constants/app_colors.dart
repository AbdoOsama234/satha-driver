import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color bg = Color(0xFF101010);
  static const Color bg2 = Color(0xFF1A1A1A);

  static const Color textMain = Colors.white;
  static const Color textSub = Color(0xFFB3B3B3);

  static const Color primaryLight = Color(0xFFC2410C);
  static const Color primaryDark = Color(0xFF8C2D12);
  static const Color primary = primaryLight;

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryLight, primaryDark],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
