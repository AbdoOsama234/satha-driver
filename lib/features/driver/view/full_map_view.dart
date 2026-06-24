import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:satha_driver/features/driver/view/trip_details_view.dart';
import '../../../core/constants/app_colors.dart';

class FullMapView extends StatefulWidget {
  final LatLng pickup;
  final LatLng dropoff;
  final String pickupTitle;
  final String dropoffTitle;

  const FullMapView({
    super.key,
    required this.pickup,
    required this.dropoff,
    required this.pickupTitle,
    required this.dropoffTitle,
  });

  @override
  State<FullMapView> createState() => _FullMapViewState();
}

class _FullMapViewState extends State<FullMapView> {
  late GoogleMapController _controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        title: const Text('الخريطة'),
        centerTitle: true,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: widget.pickup,
          zoom: 13,
        ),
        onMapCreated: (c) {
          _controller = c;
          _controller.setMapStyle(darkMapStyle);

          final bounds = LatLngBounds(
            southwest: LatLng(
              widget.pickup.latitude < widget.dropoff.latitude
                  ? widget.pickup.latitude
                  : widget.dropoff.latitude,
              widget.pickup.longitude < widget.dropoff.longitude
                  ? widget.pickup.longitude
                  : widget.dropoff.longitude,
            ),
            northeast: LatLng(
              widget.pickup.latitude > widget.dropoff.latitude
                  ? widget.pickup.latitude
                  : widget.dropoff.latitude,
              widget.pickup.longitude > widget.dropoff.longitude
                  ? widget.pickup.longitude
                  : widget.dropoff.longitude,
            ),
          );

          _controller.animateCamera(
            CameraUpdate.newLatLngBounds(bounds, 80),
          );
        },
        markers: {
          Marker(
            markerId: const MarkerId('pickup'),
            position: widget.pickup,
            infoWindow: InfoWindow(title: widget.pickupTitle),
          ),
          Marker(
            markerId: const MarkerId('dropoff'),
            position: widget.dropoff,
            infoWindow: InfoWindow(title: widget.dropoffTitle),
          ),
        },
        polylines: {
          Polyline(
            polylineId: const PolylineId('route'),
            points: [widget.pickup, widget.dropoff],
            color: Colors.greenAccent,
            width: 5,
          ),
        },
      ),
    );
  }
}
