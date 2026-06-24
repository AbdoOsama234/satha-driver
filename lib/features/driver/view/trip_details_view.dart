import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../core/constants/app_colors.dart';
import '../../orders/logic/driver_orders_cubit.dart';
import '../../orders/model/order_model.dart';
import '../../orders/model/order_status.dart';
import '../models/trip_data_model.dart';
import 'full_map_view.dart';

/// ================= DARK MAP STYLE =================
const String darkMapStyle = '''
[
  { "elementType": "geometry", "stylers": [{ "color": "#1a1a1a" }] },
  { "elementType": "labels.text.fill", "stylers": [{ "color": "#b3b3b3" }] },
  { "elementType": "labels.text.stroke", "stylers": [{ "color": "#1a1a1a" }] },
  { "featureType": "road", "elementType": "geometry", "stylers": [{ "color": "#2a2a2a" }] },
  { "featureType": "water", "elementType": "geometry", "stylers": [{ "color": "#0f252e" }] }
]
''';

class TripDetailsView extends StatefulWidget {
  final TripData trip;
  const TripDetailsView({super.key, required this.trip});

  @override
  State<TripDetailsView> createState() => _TripDetailsViewState();
}

class _TripDetailsViewState extends State<TripDetailsView> {
  final LatLng pickupLocation = const LatLng(30.0444, 31.2357);
  final LatLng dropoffLocation = const LatLng(30.0626, 31.2497);

  late final CameraPosition _cameraPosition;
  bool isOrderConfirmed = false;

  @override
  void initState() {
    super.initState();
    _cameraPosition = CameraPosition(
      target: pickupLocation,
      zoom: 14,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'تفاصيل الرحلة',
          style: TextStyle(
            color: AppColors.textMain,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          /// Dev toggle
          IconButton(
            icon: Icon(
              isOrderConfirmed ? Icons.lock_open : Icons.lock,
              color: AppColors.primary,
            ),
            onPressed: () {
              setState(() => isOrderConfirmed = !isOrderConfirmed);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          /// ================= MAP CARD =================
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.32,
              decoration: BoxDecoration(
                color: AppColors.bg2,
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  GoogleMap(
                    initialCameraPosition: _cameraPosition,
                    myLocationEnabled: false,
                    myLocationButtonEnabled: false,
                    zoomControlsEnabled: false,
                    compassEnabled: false,
                    onMapCreated: (c) => c.setMapStyle(darkMapStyle),
                    markers: {
                      Marker(
                        markerId: const MarkerId('pickup'),
                        position: pickupLocation,
                      ),
                      Marker(
                        markerId: const MarkerId('dropoff'),
                        position: dropoffLocation,
                      ),
                    },
                  ),

                  /// ===== OPEN FULL MAP BAR =====
                  Positioned(
                    bottom: 12,
                    left: 12,
                    right: 12,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FullMapView(
                              pickup: pickupLocation,
                              dropoff: dropoffLocation,
                              pickupTitle: widget.trip.pickup,
                              dropoffTitle: widget.trip.dropoff,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.bg.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.route,
                                color: AppColors.primary, size: 18),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '${widget.trip.distance} • ${widget.trip.duration}',
                                style: const TextStyle(
                                  color: AppColors.textMain,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                            const Icon(Icons.open_in_full,
                                color: AppColors.textSub, size: 16),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// ================= CONTENT =================
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                if (isOrderConfirmed) const _ClientCard(),
                _TripDetailsCard(trip: widget.trip),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),

      /// ================= START =================
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: SwipeButton.expand(
          height: 56,
          thumb: const Icon(Icons.arrow_forward, color: Colors.white),
          activeThumbColor: AppColors.primary,
          activeTrackColor: AppColors.primary.withOpacity(0.25),
          child: const Text(
            'ابدأ الرحلة',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          onSwipe: () {
            final order = OrderModel(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              pickup: widget.trip.pickup,
              dropoff: widget.trip.dropoff,
              price: widget.trip.price,
              status: OrderStatus.assigned,
              createdAt: DateTime.now(),
            );

            context.read<DriverOrdersCubit>().startOrder(order);
            Navigator.popUntil(context, (r) => r.isFirst);
          },
        ),
      ),
    );
  }
}

/// ================= TRIP DETAILS CARD =================

class _TripDetailsCard extends StatelessWidget {
  final TripData trip;
  const _TripDetailsCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _CardTitle('تفاصيل الرحلة'),
          _row(Icons.my_location, 'مكان الاستلام', trip.pickup),
          _row(Icons.flag, 'مكان التسليم', trip.dropoff),
          _row(Icons.route, 'المسافة', trip.distance),
          _row(Icons.timer, 'المدة', trip.duration),
          _row(Icons.access_time, 'موعد الرحلة', trip.time),
          _row(Icons.payments, 'السعر', trip.price),
        ],
      ),
    );
  }

  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.textSub,
                fontSize: 13,
              ),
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

/// ================= CLIENT CARD =================
class _ClientCard extends StatelessWidget {
  const _ClientCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ===== TITLE + NOTE =====
          Row(
            children: [
              const _CardTitle('بيانات العميل'),
              const SizedBox(width: 8),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'تظهر قبل الرحلة بيوم',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          const _ClientRow(
            icon: Icons.person,
            value: 'محمد أحمد',
          ),
          const SizedBox(height: 12),
          const _ClientRow(
            icon: Icons.phone,
            value: '01117154507',
          ),
        ],
      ),
    );
  }
}

/// ================= CLIENT ROW =================

class _ClientRow extends StatelessWidget {
  final IconData icon;
  final String value;

  const _ClientRow({
    required this.icon,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 12),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textMain,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

/// ================= CARD TITLE =================

class _CardTitle extends StatelessWidget {
  final String title;
  const _CardTitle(this.title);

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
