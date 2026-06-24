// import 'package:flutter/material.dart';
// import '../features/orders/model/order_model.dart';
// import 'order_status_chip.dart';
//
// class HistoryOrderCard extends StatelessWidget {
//   final OrderModel order;
//   const HistoryOrderCard({super.key, required this.order});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white.withOpacity(0.04),
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: Colors.white10),
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(order.pickup,
//                     style: const TextStyle(color: Colors.white)),
//                 const SizedBox(height: 4),
//                 Text(order.dropoff,
//                     style: const TextStyle(
//                         color: Colors.white54, fontSize: 12)),
//               ],
//             ),
//           ),
//           OrderStatusChip(status: order.status),
//         ],
//       ),
//     );
//   }
// }
