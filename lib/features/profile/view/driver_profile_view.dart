import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../core/constants/app_colors.dart';
import '../../auth/views/driver_login_view.dart';
import '../../driver/logic/driver_cubit.dart';
import '../../driver/logic/driver_state.dart';
import '../../driver/models/driver_model.dart';

class DriverProfileView extends StatefulWidget {
  const DriverProfileView({super.key});

  @override
  State<DriverProfileView> createState() => _DriverProfileViewState();
}

class _DriverProfileViewState extends State<DriverProfileView> {
  String? profileImagePath;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => profileImagePath = image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          "الملف الشخصي",
          style: TextStyle(
            color: AppColors.textMain,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocSelector<DriverCubit, DriverState, Driver?>(
        selector: (state) {
          if (state is DriverAuthenticated) return state.driver;
          return null;
        },
        builder: (context, driver) {
          if (driver == null) {
            return const Center(
              child: Text(
                "لا توجد بيانات",
                style: TextStyle(color: AppColors.textSub),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _ProfileHeader(
                imagePath: profileImagePath,
                driverName: driver.name,
                onEdit: _pickImage,
              ),
              const SizedBox(height: 20),
              const _AccountStatusCard(),
              const SizedBox(height: 16),
              _DriverInfoSection(driver: driver),
              const SizedBox(height: 16),
              _TruckInfoSection(driver: driver),
              const SizedBox(height: 16),
              const _SettingsSection(),
              const SizedBox(height: 24),
              const _LogoutButton(),
              const SizedBox(height: 100),
            ],
          );
        },
      ),
    );
  }
}

/* ================= PROFILE HEADER ================= */

class _ProfileHeader extends StatelessWidget {
  final String? imagePath;
  final String driverName;
  final VoidCallback onEdit;

  const _ProfileHeader({
    required this.imagePath,
    required this.driverName,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 55,
              backgroundColor: AppColors.primary.withOpacity(0.15),
              backgroundImage: imagePath != null
                  ? FileImage(File(imagePath!))
                  : null,
              child: imagePath == null
                  ? const Icon(Icons.person, color: AppColors.primary, size: 50)
                  : null,
            ),
            GestureDetector(
              onTap: onEdit,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Icon(
                  Icons.camera_alt,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          driverName,
          style: const TextStyle(
            color: AppColors.textMain,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          "سائق سطحة معتمد",
          style: TextStyle(color: AppColors.textSub, fontSize: 13),
        ),
      ],
    );
  }
}

/* ================= ACCOUNT STATUS ================= */

class _AccountStatusCard extends StatelessWidget {
  const _AccountStatusCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.verified, color: Colors.green),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "حساب موثق",
                  style: TextStyle(
                    color: AppColors.textMain,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "جاهز لاستقبال طلبات السطحة",
                  style: TextStyle(color: AppColors.textSub, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= DRIVER INFO ================= */

class _DriverInfoSection extends StatelessWidget {
  final Driver driver;
  const _DriverInfoSection({required this.driver});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle("معلومات السائق"),
          const SizedBox(height: 16),
          _InfoRow(icon: Icons.person, title: "الاسم", value: driver.name),
          _InfoRow(icon: Icons.phone, title: "رقم الهاتف", value: driver.phone),
          _InfoRow(
            icon: Icons.badge,
            title: "رقم الهوية",
            value: driver.nationalId,
          ),
          _InfoRow(
            icon: Icons.location_city,
            title: "المدينة",
            value: driver.city,
          ),
        ],
      ),
    );
  }
}

/* ================= TRUCK INFO ================= */

class _TruckInfoSection extends StatelessWidget {
  final Driver driver;
  const _TruckInfoSection({required this.driver});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle("معلومات السطحة"),
          const SizedBox(height: 16),
          _InfoRow(
            icon: Icons.local_shipping,
            title: "نوع المركبة",
            value: driver.truckType,
          ),
          _InfoRow(
            icon: Icons.build,
            title: "الموديل",
            value: "${driver.truckModel} ${driver.truckYear}",
          ),
          _InfoRow(
            icon: Icons.confirmation_number,
            title: "رقم اللوحة",
            value: driver.plateNumber,
          ),
        ],
      ),
    );
  }
}

/* ================= SETTINGS SECTION ================= */

class _SettingsSection extends StatelessWidget {
  const _SettingsSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle("الإعدادات"),
          const SizedBox(height: 16),
          _SettingTile(
            icon: Icons.cancel,
            title: "سياسة الالغاء",
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

/* ================= LOGOUT ================= */

class _LogoutButton extends StatelessWidget {
  const _LogoutButton();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: const Icon(Icons.logout, color: Colors.white),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.red.withOpacity(0.9),
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: () => _confirmLogout(context),
      label: const Text(
        "تسجيل الخروج",
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.bg2,
        title: const Text(
          "تأكيد تسجيل الخروج",
          style: TextStyle(color: AppColors.textMain),
        ),
        content: const Text(
          "هل أنت متأكد أنك تريد تسجيل الخروج؟",
          style: TextStyle(color: AppColors.textSub),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("إلغاء"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const DriverLoginView()),
                (route) => false,
              );
            },
            child: const Text(
              "تسجيل الخروج",
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= COMPONENTS ================= */

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: AppColors.textMain,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: AppColors.textSub, fontSize: 13),
            ),
          ),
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

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(color: AppColors.textMain)),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: AppColors.textSub,
        size: 16,
      ),
    );
  }
}
