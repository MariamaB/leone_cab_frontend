import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class MapView extends StatefulWidget {
  const MapView({super.key});

  @override
  State<MapView> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapView> {
  late GoogleMapController mapController;
  final LatLng _center = const LatLng(52.5200, 13.4050); // Berlin

  @override
  void initState() {
    super.initState();
  }

  Future<void> requestLocationPermission() async {
    await Permission.location.request();
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    requestLocationPermission();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: _center,
          zoom: 14,
        ),
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
    );
  }
}
