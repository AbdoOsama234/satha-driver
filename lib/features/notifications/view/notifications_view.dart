import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

enum NotificationType {
  newTrip,
  accepted,
  completed,
  earnings,
  warning,
  system,
}

class AppNotification {
  final String title;
  final String body;
  final String time;
  final NotificationType type;
  bool isRead;

  AppNotification({
    required this.title,
    required this.body,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}

/// ===== مصدر موحد للإشعارات =====
class NotificationsData {
  static List<AppNotification> notifications = [
    AppNotification(
      title: "رحلة جديدة قريبة منك 🚚",
      body: "يوجد طلب سحب جديد على بعد 4 كم من موقعك",
      time: "منذ 5 دقائق",
      type: NotificationType.newTrip,
    ),
    AppNotification(
      title: "تم قبول رحلتك",
      body: "تم قبول طلب السحب الخاص بك بنجاح",
      time: "منذ 20 دقيقة",
      type: NotificationType.accepted,
    ),
    AppNotification(
      title: "تم إكمال الرحلة",
      body: "تم تسليم المركبة وإغلاق الطلب رقم #1023",
      time: "اليوم 12:15 م",
      type: NotificationType.completed,
      isRead: true,
    ),
    AppNotification(
      title: "إضافة أرباح جديدة",
      body: "تم إضافة 180 ر.س إلى رصيدك",
      time: "اليوم 10:30 ص",
      type: NotificationType.earnings,
      isRead: true,
    ),
    AppNotification(
      title: "تنبيه هام",
      body: "يرجى تحديث حالة الطلب لتجنب الإيقاف",
      time: "أمس",
      type: NotificationType.warning,
    ),
  ];

  static int get unreadCount =>
      notifications.where((n) => !n.isRead).length;
}

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  int get unreadCount => NotificationsData.unreadCount;

  IconData _icon(NotificationType type) {
    switch (type) {
      case NotificationType.newTrip:
        return Icons.local_shipping;
      case NotificationType.accepted:
        return Icons.check_circle;
      case NotificationType.completed:
        return Icons.flag;
      case NotificationType.earnings:
        return Icons.payments;
      case NotificationType.warning:
        return Icons.warning_amber_rounded;
      case NotificationType.system:
        return Icons.info_outline;
    }
  }

  Color _color(NotificationType type) {
    switch (type) {
      case NotificationType.newTrip:
        return Colors.blueAccent;
      case NotificationType.accepted:
        return Colors.green;
      case NotificationType.completed:
        return Colors.teal;
      case NotificationType.earnings:
        return Colors.greenAccent;
      case NotificationType.warning:
        return Colors.orangeAccent;
      case NotificationType.system:
        return Colors.purpleAccent;
    }
  }

  void _markAsRead(int index) {
    setState(() {
      NotificationsData.notifications[index].isRead = true;
    });
  }

  void _deleteNotification(int index) {
    setState(() {
      NotificationsData.notifications.removeAt(index);
    });
  }

  void _markAllAsRead() {
    setState(() {
      for (var n in NotificationsData.notifications) {
        n.isRead = true;
      }
    });
  }

  void _goBack() {
    Navigator.pop(context, unreadCount);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        _goBack();
        return false;
      },
      child: Scaffold(
        backgroundColor: AppColors.bg,

        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: const Text(
            "الإشعارات",
            style: TextStyle(color: AppColors.textMain),
          ),
          centerTitle: true,

          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: _goBack,
          ),

          actions: [
            if (unreadCount > 0)
              TextButton(
                onPressed: _markAllAsRead,
                child: const Text(
                  "تحديد الكل كمقروء",
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
          ],
        ),

        body: NotificationsData.notifications.isEmpty
            ? const _EmptyNotifications()
            : ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: NotificationsData.notifications.length,
          itemBuilder: (context, index) {
            final item = NotificationsData.notifications[index];

            return Dismissible(
              key: Key(item.title + index.toString()),
              direction: DismissDirection.endToStart,
              background: Container(
                margin: const EdgeInsets.only(bottom: 12),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                decoration: BoxDecoration(
                  color: Colors.redAccent,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (_) => _deleteNotification(index),
              child: _NotificationCard(
                notification: item,
                icon: _icon(item.type),
                color: _color(item.type),
                onTap: () => _markAsRead(index),
              ),
            );
          },
        ),
      ),
    );
  }
}

/* ================= CARD ================= */

class _NotificationCard extends StatelessWidget {
  final AppNotification notification;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.notification,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 300),
      opacity: notification.isRead ? 0.75 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.bg2,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: notification.isRead
                    ? Colors.white10
                    : color.withOpacity(0.6),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color),
                ),
                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notification.title,
                        style: TextStyle(
                          color: AppColors.textMain,
                          fontWeight: notification.isRead
                              ? FontWeight.w500
                              : FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        notification.body,
                        style: const TextStyle(
                          color: AppColors.textSub,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        notification.time,
                        style: const TextStyle(
                          color: AppColors.textSub,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),

                if (!notification.isRead)
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* ================= EMPTY ================= */

class _EmptyNotifications extends StatelessWidget {
  const _EmptyNotifications();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 80,
            color: AppColors.primary.withOpacity(0.4),
          ),
          const SizedBox(height: 16),
          const Text(
            "لا توجد إشعارات حاليًا",
            style: TextStyle(
              color: AppColors.textMain,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "سيتم عرض الإشعارات الجديدة هنا تلقائيًا",
            style: TextStyle(
              color: AppColors.textSub,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
