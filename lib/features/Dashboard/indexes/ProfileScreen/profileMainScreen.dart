import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocationpro/features/Dashboard/indexes/ProfileScreen/customwidget/customWidgetMap.dart';
import 'package:latlong2/latlong.dart' as ll;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/models/location_poinst.dart';
import 'package:geolocationpro/providers/locationProvider.dart';

final mapControllerProvider = Provider<MapController>((ref) {
  final controller = MapController();

  /// Keep alive while screen is open
  ref.keepAlive();

  return controller;
});
final todayLocationsProvider = Provider<List<LocationPoint>>((ref) {
  final all = ref.watch(locationListProvider);

  final now = DateTime.now();

  return all
      .where(
        (e) =>
            e.timestamp.year == now.year &&
            e.timestamp.month == now.month &&
            e.timestamp.day == now.day,
      )
      .toList();
});
final todayPolylineProvider = Provider<List<ll.LatLng>>((ref) {
  final today = ref.watch(todayLocationsProvider);

  return today.map((e) => ll.LatLng(e.latitude, e.longitude)).toList();
});

class MapScreen extends ConsumerStatefulWidget {
  const MapScreen({super.key});

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  // final MapController mapController = MapController();
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final mapController = ref.watch(mapControllerProvider);
    final points = ref.watch(todayPolylineProvider);
    final locations = ref.watch(todayLocationsProvider);

    if (points.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        mapController.move(points.last, 17);
      });
    }

    final center = points.isNotEmpty
        ? points.last
        : const ll.LatLng(12.9716, 77.5946);

    /// Auto-center map to latest point
    if (points.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        mapController.move(points.last, 17);
      });
    }

    // final center = points.isNotEmpty
    //     ? points.last
    //     : const ll.LatLng(12.9716, 77.5946);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        elevation: 0,
        title: const Text("Tracking"),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(initialCenter: center, initialZoom: 16),
            children: [
              /// Map tiles
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName: "com.example.geofence",
              ),

              /// Polyline
              if (points.length >= 2)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: points,
                      color: Colors.green,
                      strokeWidth: 4,
                    ),
                  ],
                ),

              /// Marker
              MarkerLayer(
                markers: locations.map((loc) {
                  return Marker(
                    point: ll.LatLng(loc.latitude, loc.longitude),
                    width: 80,
                    height: 60,
                    child: GestureDetector(
                      onTap: () {
                        showPointDetails(context, loc);
                      },
                      child: Column(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.orange,
                            size: 28,
                          ),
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
                              _formatTime(loc.timestamp),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),

          /// HRM Dashboard Summary
          // Positioned(
          //   top: 80,
          //   left: 20,
          //   right: 20,
          //   child: _summaryCard(points, locations),
          // ),
          Positioned(
            top: MediaQuery.of(context).padding.top + kToolbarHeight + 12,
            left: 20,
            right: 20,
            child: GestureDetector(
              onTap: () {
                setState(() => isExpanded = !isExpanded);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(16),
                ),
                height: isExpanded
                    ? MediaQuery.of(context).size.height * .4
                    : 60,
                child: isExpanded
                    ? _summaryCard(points, locations)
                    : const Center(
                        child: Text(
                          "Tap to view summary",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
              ),
            ),
          ),

          /// Bottom Buttons
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _roundButton(Icons.my_location, () {
                  if (points.isNotEmpty) {
                    mapController.move(points.last, 17);
                  }
                }),
                _roundButton(Icons.zoom_in, () {
                  mapController.move(center, mapController.camera.zoom + 1);
                }),
                _roundButton(Icons.zoom_out, () {
                  mapController.move(center, mapController.camera.zoom - 1);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // HRM SUMMARY DASHBOARD
  // ---------------------------------------------------------------------------

  Widget _summaryCard(List<ll.LatLng> points, List<LocationPoint> locations) {
    if (locations.isEmpty) return const SizedBox();

    final totalDistance = _calculateDistance(points);
    final startTime = locations.first.timestamp;
    final endTime = locations.last.timestamp;
    final duration = endTime.difference(startTime);
    final totalSeconds = duration.inSeconds == 0 ? 1 : duration.inSeconds;

    final avgSpeed = (totalDistance / totalSeconds) * 3.6; // m/s → km/h

    final first = locations.first;
    final last = locations.last;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.75),
        borderRadius: BorderRadius.circular(18),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Employee Tracking Summary",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _infoTile(
                    Icons.directions_walk,
                    "${(totalDistance / 1000).toStringAsFixed(2)} km",
                    "Distance",
                  ),
                ),
                Expanded(
                  child: _infoTile(
                    Icons.timer,
                    _formatDuration(duration),
                    "Duration",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _infoTile(
                    Icons.speed,
                    "${avgSpeed.toStringAsFixed(1)} km/h",
                    "Avg Speed",
                  ),
                ),
                Expanded(
                  child: _infoTile(
                    Icons.location_on,
                    locations.length.toString(),
                    "Points Logged",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _infoTile(Icons.satellite_alt, last.source, "Source"),
                ),
                Expanded(
                  child: _infoTile(
                    Icons.update,
                    _formatTime(endTime),
                    "Last Update",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            _locationRow("Start", first.latitude, first.longitude),
            const SizedBox(height: 6),
            _locationRow("Current", last.latitude, last.longitude),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Utility Widgets
  // ---------------------------------------------------------------------------

  Widget _infoTile(IconData icon, String value, String label) {
    return Row(
      children: [
        Icon(icon, color: Colors.orangeAccent, size: 20),
        const SizedBox(width: 6),
        Expanded(
          // ⭐ ADD THIS
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _locationRow(String label, double lat, double lng) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$label Location:",
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
        Text(
          "${lat.toStringAsFixed(4)}, ${lng.toStringAsFixed(4)}",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Distance Calculation
  // ---------------------------------------------------------------------------

  double _calculateDistance(List<ll.LatLng> points) {
    double total = 0;
    const dist = ll.Distance();

    for (int i = 1; i < points.length; i++) {
      total += dist.distance(points[i - 1], points[i]);
    }
    return total;
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  String _formatDuration(Duration d) {
    return "${d.inHours.toString().padLeft(2, '0')}:"
        "${(d.inMinutes % 60).toString().padLeft(2, '0')}:"
        "${(d.inSeconds % 60).toString().padLeft(2, '0')}";
  }

  String _formatTime(DateTime time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final period = time.hour >= 12 ? "PM" : "AM";

    return "${hour.toString().padLeft(2, '0')}:"
        "${time.minute.toString().padLeft(2, '0')} $period";
  }

  Widget _roundButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: const BoxDecoration(
          color: Colors.black87,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}
