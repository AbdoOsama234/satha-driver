import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:satha_driver/features/auth/views/signup_view.dart';

import '../../../custom_btn.dart';
import '../../../custom_text.dart';
import '../../../custom_txtfield.dart';
import '../../driver/view/driver_home_view.dart';

class DriverLoginView extends StatefulWidget {
  const DriverLoginView({super.key});

  @override
  State<DriverLoginView> createState() => _DriverLoginViewState();
}

class _DriverLoginViewState extends State<DriverLoginView> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void _login() {
    if (emailController.text.trim().isEmpty) {
      showToast(
        context,
        message: 'من فضلك أدخل اسم المستخدم',
        success: false,
      );
      return;
    }

    if (passwordController.text.isEmpty) {
      showToast(
        context,
        message: 'من فضلك أدخل كلمة المرور',
        success: false,
      );
      return;
    }

    /// نجاح تسجيل الدخول
    showToast(
      context,
      message: 'تم تسجيل الدخول بنجاح 🚚',
      success: true,
    );

    /// الانتقال لصفحة الهوم بعد نصف ثانية
    Future.delayed(const Duration(milliseconds: 600), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const DriverHomeView(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// IMAGE
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.55,
            width: double.infinity,
            child: Image.asset(
              "assets/onboarding/IMP2.jpeg",
              fit: BoxFit.cover,
              alignment: Alignment.centerLeft,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const Spacer(),

                /// GLASS CARD
                ClipRRect(
                  borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(32)),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.fromLTRB(24, 32, 24, 24),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.02),
                        borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(32)),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            'اختار طلباتك بنفسك\nطلبات سحب فورية ومجدولة\nوشغل منظم بدون ضغط',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                              height: 1.6,
                              fontFamily: 'Cairo',
                            ),
                          ),

                          const Gap(28),

                          /// USERNAME
                          CustomTextField(
                            controller: emailController,
                            hintText: "اسم المستخدم",
                            icon: Icons.person,
                          ),

                          const Gap(18),

                          /// PASSWORD
                          CustomTextField(
                            controller: passwordController,
                            hintText: "كلمة المرور",
                            icon: Icons.lock,
                            isPassword: true,
                          ),

                          const Gap(28),

                          /// LOGIN BTN
                          CustomBtn(
                            onTap: _login,
                            text: "دخول السائق",
                            width: double.infinity,
                            height: 56,
                            size: 16,
                          ),

                          const Gap(20),

                          /// SIGN UP
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const CustomText(
                                text: "لسه مش مسجل؟",
                                color: Colors.white60,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                      const DriverSignupView(),
                                    ),
                                  );
                                },
                                child: const CustomText(
                                  text: " انضم الينا",
                                  color: Colors.redAccent,
                                  weight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          const Gap(12),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
void showToast(BuildContext context,
    {required String message, bool success = true}) {
  final overlay = Overlay.of(context);

  late OverlayEntry entry;

  entry = OverlayEntry(
    builder: (_) => Positioned(
      bottom: 90,
      left: 20,
      right: 20,
      child: Material(
        color: Colors.transparent,
        child: AnimatedOpacity(
          opacity: 1,
          duration: const Duration(milliseconds: 250),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              color: Colors.black.withOpacity(0.85),
              border: Border.all(
                color: success
                    ? Colors.greenAccent.withOpacity(0.4)
                    : Colors.redAccent.withOpacity(0.4),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  success
                      ? Icons.check_circle_rounded
                      : Icons.error_rounded,
                  color:
                  success ? Colors.greenAccent : Colors.redAccent,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  overlay.insert(entry);

  Future.delayed(const Duration(seconds: 3), () {
    entry.remove();
  });
}
