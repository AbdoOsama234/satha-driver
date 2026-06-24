// import 'dart:ui';
// import 'package:flutter/material.dart';
// import '../features/orders/model/order_model.dart';
// import '../features/orders/model/order_status.dart';
// import 'order_status_chip.dart';
//
// class ActiveOrderCard extends StatelessWidget {
//   final OrderModel order;
//   final VoidCallback onNext;
//
//   const ActiveOrderCard({
//     super.key,
//     required this.order,
//     required this.onNext,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(24),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
//         child: Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.06),
//             borderRadius: BorderRadius.circular(24),
//             border: Border.all(color: Colors.white12),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               OrderStatusChip(status: order.status),
//               const SizedBox(height: 12),
//               Text('📍 ${order.pickup}',
//                   style: const TextStyle(color: Colors.white)),
//               Text('🏁 ${order.dropoff}',
//                   style: const TextStyle(color: Colors.white54)),
//               const SizedBox(height: 16),
//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   style: ButtonStyle(
//                     backgroundColor:
//                     MaterialStateProperty.all(Colors.greenAccent),
//                   ),
//                   onPressed: onNext,
//                   child: Text(
//                     order.status.actionText,
//                     style: const TextStyle(
//                       color: Colors.black,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
