import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../custom_text.dart';
import '../../../custom_txtfield.dart';
import '../../../root.dart';
import '../../../shared/custom_button.dart';
import '../../driver/logic/driver_cubit.dart';
import '../../driver/logic/driver_state.dart';
import '../../driver/models/driver_model.dart';

class DriverSignupView extends StatefulWidget {
  const DriverSignupView({super.key});

  @override
  State<DriverSignupView> createState() => _DriverSignupViewState();
}

class _DriverSignupViewState extends State<DriverSignupView> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final _driverFormKey = GlobalKey<FormState>();
  final _truckFormKey = GlobalKey<FormState>();

  /// Driver Controllers
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final nationalIdController = TextEditingController();
  final cityController = TextEditingController();

  /// Truck Controllers
  final truckTypeController = TextEditingController();
  final truckModelController = TextEditingController();
  final truckYearController = TextEditingController();
  final plateNumberController = TextEditingController();

  final List<String> stepTitles = [
    "بيانات السائق",
    "بيانات السطحة",
    "تأكيد البيانات",
  ];

  void nextPage() {
    if (currentPage == 0 && !_driverFormKey.currentState!.validate()) return;
    if (currentPage == 1 && !_truckFormKey.currentState!.validate()) return;

    if (currentPage < 2) {
      setState(() => currentPage++);
      _pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutQuart,
      );
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      setState(() => currentPage--);
      _pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutQuart,
      );
    }
  }

  Future<void> submit() async {
    final driver = Driver(
      id: "DRV-${DateTime.now().millisecondsSinceEpoch}",
      name: nameController.text,
      phone: phoneController.text,
      nationalId: nationalIdController.text,
      city: cityController.text,
      truckType: truckTypeController.text,
      truckModel: truckModelController.text,
      truckYear: truckYearController.text,
      plateNumber: plateNumberController.text,
    );
    context.read<DriverCubit>().registerDriver(driver);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallDevice = size.height < 700;

    return Scaffold(
      backgroundColor: AppColors.bg,
      resizeToAvoidBottomInset: true,
      body: BlocListener<DriverCubit, DriverState>(
        listener: (context, state) {
          if (state is DriverAuthenticated) {
            _showSuccessToast(context, "تم إنشاء الحساب بنجاح 🎉");
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const DriverRootView()),
            );
          } else if (state is DriverError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        child: Stack(
          children: [
            /// Background Image with Gradient Overlay
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: size.height * 0.45,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset("assets/onboarding/IMP.jpeg", fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.black.withOpacity(0.3), AppColors.bg],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SafeArea(
              child: Column(
                children: [
                  Gap(isSmallDevice ? 20 : 40),
                  const CustomText(
                    text: "تسجيل سائق جديد",
                    size: 26,
                    weight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  const Gap(8),
                  CustomText(
                    text: "انضم إلى أسطولنا وابدأ العمل اليوم",
                    size: 14,
                    color: Colors.white.withOpacity(0.7),
                  ),
                  Gap(isSmallDevice ? 20 : 35),

                  Expanded(
                    child: BlocBuilder<DriverCubit, DriverState>(
                      builder: (context, state) {
                        final isLoading = state is DriverLoading;
                        return Stack(
                          children: [
                            /// Main Card with Glassmorphism
                            Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.03),
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(32),
                                ),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.1),
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(32),
                                ),
                                child: BackdropFilter(
                                  filter: ImageFilter.blur(
                                    sigmaX: 15,
                                    sigmaY: 15,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      24,
                                      30,
                                      24,
                                      20,
                                    ),
                                    child: Column(
                                      children: [
                                        _buildModernStepper(),
                                        const Gap(30),
                                        Expanded(
                                          child: PageView(
                                            controller: _pageController,
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            children: [
                                              _buildDriverStep(),
                                              _buildTruckStep(),
                                              _buildConfirmStep(),
                                            ],
                                          ),
                                        ),
                                        const Gap(20),
                                        _buildActionButtons(isLoading),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            /// Loading Overlay
                            if (isLoading)
                              Positioned.fill(
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.5),
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(32),
                                    ),
                                  ),
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────── Stepper ─────────────

  Widget _buildModernStepper() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(3, (index) {
            final isActive = currentPage >= index;
            final isCurrent = currentPage == index;
            return Expanded(
              child: Row(
                children: [
                  if (index > 0)
                    Expanded(
                      child: Container(
                        height: 2,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        color: isActive
                            ? AppColors.primary
                            : Colors.white.withOpacity(0.1),
                      ),
                    ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isCurrent
                          ? AppColors.primary
                          : (isActive
                                ? AppColors.primary.withOpacity(0.2)
                                : Colors.white.withOpacity(0.05)),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isActive
                            ? AppColors.primary
                            : Colors.white.withOpacity(0.1),
                      ),
                      boxShadow: isCurrent
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ]
                          : [],
                    ),
                    child: Center(
                      child: isActive && !isCurrent
                          ? const Icon(
                              Icons.check,
                              size: 20,
                              color: Colors.white,
                            )
                          : CustomText(
                              text: "${index + 1}",
                              size: 14,
                              weight: FontWeight.bold,
                              color: isCurrent
                                  ? Colors.white
                                  : Colors.white.withOpacity(0.5),
                            ),
                    ),
                  ),
                  if (index < 2 && index == 0) const Spacer(),
                ],
              ),
            );
          }),
        ),
        const Gap(12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: stepTitles.asMap().entries.map((entry) {
            final isCurrent = currentPage == entry.key;
            return Expanded(
              child: CustomText(
                text: entry.value,
                size: 11,
                textAlign: TextAlign.center,
                weight: isCurrent ? FontWeight.bold : FontWeight.normal,
                color: isCurrent ? Colors.white : Colors.white.withOpacity(0.4),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ───────────── Form Steps ─────────────

  Widget _buildDriverStep() {
    return Form(
      key: _driverFormKey,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildStepHeader("بيانات السائق الشخصية", Icons.person_outline),
          const Gap(24),
          _field(nameController, "الاسم الكامل", Icons.person_rounded),
          const Gap(16),
          _field(
            phoneController,
            "رقم الجوال",
            Icons.phone_android_rounded,
            keyboardType: TextInputType.phone,
          ),
          const Gap(16),
          _field(
            nationalIdController,
            "رقم الهوية / الإقامة",
            Icons.badge_outlined,
            keyboardType: TextInputType.number,
          ),
          const Gap(16),
          _field(cityController, "المدينة", Icons.location_city_rounded),
        ],
      ),
    );
  }

  Widget _buildTruckStep() {
    return Form(
      key: _truckFormKey,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildStepHeader(
            "تفاصيل المركبة (السطحة)",
            Icons.local_shipping_outlined,
          ),
          const Gap(24),
          _field(truckTypeController, "نوع السطحة", Icons.category_outlined),
          const Gap(16),
          _field(
            truckModelController,
            "موديل السيارة",
            Icons.car_repair_rounded,
          ),
          const Gap(16),
          _field(
            truckYearController,
            "سنة الصنع",
            Icons.calendar_today_rounded,
            keyboardType: TextInputType.number,
          ),
          const Gap(16),
          _field(plateNumberController, "رقم اللوحة", Icons.pin_end_rounded),
        ],
      ),
    );
  }

  Widget _buildConfirmStep() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.task_alt_rounded,
            size: 80,
            color: AppColors.primary,
          ),
        ),
        const Gap(24),
        const CustomText(
          text: "جاهز للانطلاق؟",
          size: 22,
          weight: FontWeight.bold,
          color: Colors.white,
        ),
        const Gap(12),
        CustomText(
          text: "يرجى مراجعة كافة البيانات المدخلة قبل إتمام الطلب.",
          size: 14,
          textAlign: TextAlign.center,
          color: Colors.white.withOpacity(0.6),
        ),
      ],
    );
  }

  // ───────────── Helpers ─────────────

  Widget _buildStepHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const Gap(10),
        CustomText(
          text: title,
          size: 18,
          weight: FontWeight.bold,
          color: Colors.white,
        ),
      ],
    );
  }

  Widget _buildActionButtons(bool isLoading) {
    return Row(
      children: [
        if (currentPage > 0)
          Expanded(
            child: CustomButton(
              text: "السابق",
              onTap: isLoading ? null : previousPage,
              color: Colors.white.withOpacity(0.05),
            ),
          ),
        if (currentPage > 0) const Gap(12),
        Expanded(
          child: CustomButton(
            text: currentPage == 2 ? "إتمام التسجيل" : "التالي",
            onTap: isLoading ? null : (currentPage == 2 ? submit : nextPage),
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController controller,
    String hint,
    IconData icon, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return CustomTextField(
      controller: controller,
      hintText: hint,
      icon: icon,
      keyboardType: keyboardType,
      validator: (value) {
        if (value == null || value.isEmpty) return "هذا الحقل مطلوب";
        return null;
      },
    );
  }

  void _showSuccessToast(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white),
            const Gap(12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: Colors.green.shade800,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
