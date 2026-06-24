// import 'dart:ui';
// import 'package:flutter/material.dart';
// import '../features/driver/logic/driver_state.dart';
//
// class DriverStatusHeader extends StatelessWidget {
//   final DriverState state;
//   const DriverStatusHeader({super.key, required this.state});
//
//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(26),
//       child: BackdropFilter(
//         filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
//         child: Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: Colors.white.withOpacity(0.06),
//             borderRadius: BorderRadius.circular(26),
//             border: Border.all(color: Colors.white10),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 54,
//                 height: 54,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: state.isOnline
//                       ? Colors.greenAccent.withOpacity(0.2)
//                       : Colors.redAccent.withOpacity(0.2),
//                 ),
//                 child: Icon(
//                   state.isOnline
//                       ? Icons.local_shipping
//                       : Icons.pause_circle,
//                   color: state.isOnline
//                       ? Colors.greenAccent
//                       : Colors.redAccent,
//                   size: 30,
//                 ),
//               ),
//               const SizedBox(width: 16),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     state.isOnline ? 'أنت متاح للعمل' : 'غير متاح حالياً',
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     state.activeOrder != null
//                         ? 'لديك طلب جاري التنفيذ'
//                         : 'لا يوجد طلب نشط',
//                     style: const TextStyle(
//                       color: Colors.white54,
//                       fontSize: 13,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
