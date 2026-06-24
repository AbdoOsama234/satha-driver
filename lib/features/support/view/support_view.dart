import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class SupportView extends StatelessWidget {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          "الدعم الفني",
          style: TextStyle(color: AppColors.textMain),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "تواصل مع فريق الدعم",
            style: TextStyle(
              color: AppColors.textMain,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "اختر وسيلة الاتصال المناسبة وسيقوم فريقنا بمساعدتك فورًا",
            style: TextStyle(
              color: AppColors.textSub,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 20),

          /// ===== بطاقة الاتصال الرئيسية =====
          _CallSupportCard(
            title: "اتصال بالدعم الفني",
            subtitle: "خدمة عملاء متاحة على مدار الساعة",
            phone: "920013471",
            isPrimary: true,
          ),

          /// ===== رقم الطوارئ =====
          _CallSupportCard(
            title: "رقم الطوارئ",
            subtitle: "للحالات العاجلة فقط",
            phone: "920013471",
          ),

          const SizedBox(height: 30),

          /// ===== معلومات الدعم =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.bg2,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white10),
            ),
            child: const Column(
              children: [
                Icon(
                  Icons.support_agent,
                  color: AppColors.primary,
                  size: 40,
                ),
                SizedBox(height: 12),
                Text(
                  "الدعم الفني متاح 24/7",
                  style: TextStyle(
                    color: AppColors.textMain,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  "يمكنك الاتصال بنا في أي وقت، وسيقوم فريقنا بالرد عليك ومساعدتك في أسرع وقت ممكن",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.textSub,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          /// ===== ملاحظات سريعة =====
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.bg2.withOpacity(0.7),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "نصائح عند التواصل:",
                  style: TextStyle(
                    color: AppColors.textMain,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                _TipRow(text: "تأكد من ذكر رقم الطلب عند الاتصال"),
                _TipRow(text: "وضح المشكلة باختصار"),
                _TipRow(text: "احتفظ بسجل المكالمة عند الحاجة"),
              ],
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

/* ================= بطاقة الاتصال ================= */

class _CallSupportCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String phone;
  final bool isPrimary;

  const _CallSupportCard({
    required this.title,
    required this.subtitle,
    required this.phone,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isPrimary
              ? AppColors.primary.withOpacity(0.4)
              : Colors.white10,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () {
            // هنا لاحقًا:
            // launchUrl(Uri.parse("tel:$phone"));
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.phone,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppColors.textMain,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: AppColors.textSub,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      phone,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Icon(
                      Icons.arrow_forward_ios,
                      color: AppColors.textSub,
                      size: 14,
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ================= نصائح ================= */

class _TipRow extends StatelessWidget {
  final String text;

  const _TipRow({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(
            Icons.check_circle_outline,
            color: AppColors.primary,
            size: 18,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: AppColors.textSub,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
