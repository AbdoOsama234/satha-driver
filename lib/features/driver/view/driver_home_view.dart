import 'package:flutter/material.dart';
import '../models/trip_data_model.dart';
import '../widgets/driver_header.dart';
import '../widgets/day_section.dart';

class DriverHomeView extends StatelessWidget {
  const DriverHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F1A),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const DriverHeader(),
            const SizedBox(height: 28),

            /// ================= اليوم =================
            DaySection(
              dayTitle: 'اليوم',
              trips: const [
                TripData(
                  pickup: 'حي النرجس',
                  dropoff: 'حي العليا',
                  price: '180 ر.س',
                  time: '10:30 ص',
                  distance: '15 كم',
                  duration: '45 دقيقة',
                ),
                TripData(
                  pickup: 'شارع الملك فهد',
                  dropoff: 'الدائري الشمالي',
                  price: '220 ر.س',
                  time: '02:00 م',
                  distance: '20 كم',
                  duration: '1 ساعة 50 دقيقة',
                ),
              ],
            ),

            /// ================= غدًا =================
            DaySection(
              dayTitle: 'غدًا',
              trips: const [
                TripData(
                  pickup: 'حي الملقا',
                  dropoff: 'حي الياسمين',
                  price: '150 ر.س',
                  time: '11:00 ص',
                  distance: '9 كم',
                  duration: '20 دقيقة',
                ),
              ],
            ),

            /// ================= بعد غد =================
            DaySection(
              dayTitle: 'بعد غد',
              trips: const [
                TripData(
                  pickup: 'حي الصحافة',
                  dropoff: 'حي العارض',
                  price: '200 ر.س',
                  time: '09:00 ص',
                  distance: '15 كم',
                  duration: '30 دقيقة',
                ),
                TripData(
                  pickup: 'حي الرمال',
                  dropoff: 'حي النسيم',
                  price: '170 ر.س',
                  time: '01:30 م',
                  distance: '11 كم',
                  duration: '22 دقيقة',
                ),
              ],
            ),

            /// ================= الأسبوع القادم =================
            const DaySection(
              dayTitle: 'الأسبوع القادم',
              trips: [],
            ),
          ],
        ),
      ),
    );
  }
}
