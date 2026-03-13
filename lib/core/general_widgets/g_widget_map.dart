import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:super_app/core/general_functions/g_fun_open_map.dart';

class GWidgetMap extends StatelessWidget {
  const GWidgetMap({
    super.key,
    required this.latitude,
    required this.longitude,
    this.height = 220,
    this.zoom = 14.0,
    this.showCoordsOverlay = true,
    this.borderRadius = 16,
  });
  final double latitude;
  final double longitude;
  final double height;
  final double zoom;
  final bool showCoordsOverlay;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final center = LatLng(latitude, longitude);

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: FlutterMap(
          options: MapOptions(
            initialCenter: center,
            onTap: (tapPosition, point) async {
              await GFunOpenMap.openMapAt(lat: latitude, lng: longitude);
            },
            initialZoom: zoom,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.drag |
                  InteractiveFlag.pinchZoom |
                  InteractiveFlag.doubleTapZoom,
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
              subdomains: const ['a', 'b', 'c'],
              userAgentPackageName: 'com.kelshi.super_app',
            ),
            MarkerLayer(markers: [
              Marker(
                point: center,
                width: 40,
                height: 40,
                alignment: Alignment.topCenter,
                child: const _Pin(),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}

class _Pin extends StatelessWidget {
  const _Pin();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [const Icon(Icons.location_on, size: 36, color: Colors.red)],
    );
  }
}
