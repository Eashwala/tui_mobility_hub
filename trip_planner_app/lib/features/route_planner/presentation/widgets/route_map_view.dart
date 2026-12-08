import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../domain/entities/route_result.dart';

class RouteMapView extends StatelessWidget {
  final RouteResult route;

  const RouteMapView({super.key, required this.route});

  @override
  Widget build(BuildContext context) {
    final points = <LatLng>[
      LatLng(
        route.legs.first.fromCoordinates.latitude,
        route.legs.first.fromCoordinates.longitude,
      ),
      ...route.legs.map(
        (leg) =>
            LatLng(leg.toCoordinates.latitude, leg.toCoordinates.longitude),
      ),
    ];

    final cityLabels = <String>[
      route.legs.first.from,
      ...route.legs.map((leg) => leg.to),
    ];

    final bounds = LatLngBounds.fromPoints(points);

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 280,
        child: FlutterMap(
          key: ValueKey(cityLabels.join('->')),
          options: MapOptions(
            initialCameraFit: CameraFit.bounds(
              bounds: bounds,
              padding: const EdgeInsets.all(48),
            ),
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://openstreetmap.org{z}/{x}/{y}.png',
              userAgentPackageName: 'com.tui.mobility_hub',
            ),
            PolylineLayer(
              polylines: [
                Polyline(
                  points: points,
                  strokeWidth: 4.0,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ],
            ),
            MarkerLayer(
              markers: [
                for (int i = 0; i < points.length; i++)
                  Marker(
                    point: points[i],
                    width: 90,
                    height: 54,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black87,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            cityLabels[i],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Icon(
                          i == 0
                              ? Icons.trip_origin
                              : (i == points.length - 1
                                    ? Icons.location_on
                                    : Icons.connecting_airports),
                          color: i == points.length - 1
                              ? Colors.red
                              : Theme.of(context).colorScheme.primary,
                          size: 26,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
