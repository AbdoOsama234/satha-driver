// import 'package:flutter/material.dart';
// import '../features/orders/model/order_status.dart';
//
// extension OrderStatusUiX on OrderStatus {
//   /// اسم الحالة بالعربي
//   String get label {
//     switch (this) {
//       case OrderStatus.assigned:
//         return 'تم تعيين الطلب';
//       case OrderStatus.onTheWay:
//         return 'في الطريق';
//       case OrderStatus.arrived:
//         return 'وصل لموقع الاستلام';
//       case OrderStatus.pickupPhotos:
//         return 'تصوير قبل الاستلام';
//       case OrderStatus.loading:
//         return 'جاري التحميل';
//       case OrderStatus.delivered:
//         return 'تم التسليم';
//       case OrderStatus.deliveryPhotos:
//         return 'تصوير بعد التسليم';
//       case OrderStatus.completed:
//         return 'الطلب مكتمل';
//     }
//   }
//
//   /// لون مناسب لكل حالة (للـ UI)
//   Color get color {
//     switch (this) {
//       case OrderStatus.assigned:
//         return Colors.orangeAccent;
//       case OrderStatus.onTheWay:
//         return Colors.blueAccent;
//       case OrderStatus.arrived:
//         return Colors.amber;
//       case OrderStatus.pickupPhotos:
//         return Colors.deepOrangeAccent;
//       case OrderStatus.loading:
//         return Colors.purpleAccent;
//       case OrderStatus.delivered:
//         return Colors.tealAccent;
//       case OrderStatus.deliveryPhotos:
//         return Colors.greenAccent;
//       case OrderStatus.completed:
//         return Colors.green;
//     }
//   }
// }
