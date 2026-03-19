import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatelessWidget {
  final double lat;
  final double lng;

  const MapScreen({super.key, required this.lat, required this.lng});

  @override
  Widget build(BuildContext context) {
    final location = LatLng(lat, lng);
    return GoogleMap(
      myLocationEnabled: false,
      myLocationButtonEnabled: false,
      initialCameraPosition: CameraPosition(target: location, zoom: 16),
      markers: {
        Marker(markerId: MarkerId('place_location'), position: location),
      },
    );
  }
}
