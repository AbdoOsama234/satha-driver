import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapView extends StatefulWidget {
  const GoogleMapView({super.key});

  @override
  State<GoogleMapView> createState() => _GoogleMapViewState();
}

class _GoogleMapViewState extends State<GoogleMapView> {
  late GoogleMapController mapController;

  final LatLng initialLocation = const LatLng(30.0444, 31.2357); // Cairo

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0F1A),
        title: const Text(
          'الخريطة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(30.0444, 31.2357),
          zoom: 14,
        ),
        onMapCreated: (controller) {
          mapController = controller;
          // controller.setMapStyle(darkMapStyle);
        },
        myLocationEnabled: false,
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
        compassEnabled: false,
        markers: {
          Marker(
            markerId: const MarkerId('marker_1'),
            position: LatLng(30.0444, 31.2357),
            infoWindow: const InfoWindow(title: 'موقعي الحالي'),
          ),
        },
      )

    );
  }
}
