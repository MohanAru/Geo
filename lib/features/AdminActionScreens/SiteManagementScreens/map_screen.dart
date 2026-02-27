import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/common/commonButon.dart';
import 'package:geolocationpro/providers/location_type_provider.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

import 'polygon_result_screen.dart';

class MapScreen extends ConsumerStatefulWidget {
  final String? locationName;
  final bool viewOnly;
  final Map<String, dynamic>? payload;

  const MapScreen({
    super.key,
    this.locationName,
    this.viewOnly = false,
    this.payload,
  });

  @override
  ConsumerState<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends ConsumerState<MapScreen> {
  final MapController controller = MapController();

  LatLng? userLocation;
  LatLng? circleCenter;

  double radius = 0;

  bool isCircleConfirmed = false;
  bool isPreviewMode = false;
  bool initialZoomDone = false;

  final List<LatLng> polygonPoints = [];
  int? retakeIndex;

  StreamSubscription<Position>? positionStream;

  @override
  void initState() {
    super.initState();
    // FrameTracker.start();

    if (widget.viewOnly && widget.payload != null) {
      _loadViewOnlyPayload();
    } else {
      _initLocation();
    }
  }

  void _loadViewOnlyPayload() {
    final p = widget.payload!;
    final circle = p["circle"];
    final polygon = p["polygon"] as List;

    circleCenter = LatLng(circle["latitude"], circle["longitude"]);
    radius = circle["radius"].toDouble();

    polygonPoints.clear();
    polygonPoints.addAll(
      polygon.map((e) => LatLng(e["latitude"], e["longitude"])),
    );

    isCircleConfirmed = true;
    isPreviewMode = true;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.move(circleCenter!, 19.5);
    });
    // FrameTracker.stopAndPrint();
  }

  Future<void> _initLocation() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      await Geolocator.openLocationSettings();
      return;
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) return;

    final pos = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.bestForNavigation,
    );

    userLocation = LatLng(pos.latitude, pos.longitude);

    final type = ref.read(locationTypeProvider);
    radius = type == LocationType.office ? 40 : 70;
    final zoom = type == LocationType.office ? 20.0 : 19.0;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!initialZoomDone) {
        controller.move(userLocation!, zoom);
        initialZoomDone = true;
      }
    });

    _startLiveLocation();
  }

  void _startLiveLocation() {
    positionStream =
        Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: 1,
          ),
        ).listen((pos) {
          setState(() {
            userLocation = LatLng(pos.latitude, pos.longitude);
          });
        });
  }

  void _handleMapTap(LatLng point) {
    if (widget.viewOnly || isPreviewMode) return;

    if (!isCircleConfirmed) {
      setState(() => circleCenter = point);
      return;
    }

    final dist = Geolocator.distanceBetween(
      circleCenter!.latitude,
      circleCenter!.longitude,
      point.latitude,
      point.longitude,
    );

    if (dist > radius) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Selected point must be inside the defined area",
            style: AppTheme.bodycontentStyle(context),
          ),
        ),
      );
      return;
    }

    setState(() {
      if (retakeIndex != null) {
        polygonPoints.insert(retakeIndex!, point);
        retakeIndex = null;
      } else {
        polygonPoints.add(point);
      }
    });
  }

  void _showPointOptions(int index) {
    if (isPreviewMode || widget.viewOnly) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Point ${index + 1}"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                retakeIndex = index;
                polygonPoints.removeAt(index);
              });
            },
            child: const Text("Retake"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                polygonPoints.removeAt(index);
              });
            },
            child: const Text(
              "Delete Permanently",
              style: TextStyle(color: Colors.red),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
        ],
      ),
    );
  }

  Map<String, dynamic> _buildPayload() {
    return {
      "name": widget.locationName ?? "Unnamed",
      "type": ref.read(locationTypeProvider)!.name,
      "circle": {
        "latitude": circleCenter!.latitude,
        "longitude": circleCenter!.longitude,
        "radius": radius,
      },
      "polygon": polygonPoints
          .map((e) => {"latitude": e.latitude, "longitude": e.longitude})
          .toList(),
    };
  }

  @override
  void dispose() {
    positionStream?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final type = ref.watch(locationTypeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Map", style: AppTheme.bodycontentStyle(context)),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: controller,
            options: MapOptions(
              initialCenter: circleCenter ?? userLocation ?? const LatLng(0, 0),
              initialZoom: 19,
              interactionOptions: InteractionOptions(
                flags: widget.viewOnly
                    ? InteractiveFlag.drag
                    : InteractiveFlag.drag,
              ),
              onTap: widget.viewOnly ? null : (_, p) => _handleMapTap(p),
            ),
            children: [
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName: "com.example.office_geo_app",
              ),

              if (circleCenter != null)
                CircleLayer(
                  circles: [
                    CircleMarker(
                      point: circleCenter!,
                      radius: radius,
                      useRadiusInMeter: true,
                      color: Colors.blue.withOpacity(.3),
                      borderColor: Colors.blue,
                      borderStrokeWidth: 2,
                    ),
                  ],
                ),

              if (userLocation != null && !widget.viewOnly)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: userLocation!,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.my_location,
                        color: Colors.blue,
                        size: 28,
                      ),
                    ),
                  ],
                ),

              if (polygonPoints.isNotEmpty)
                MarkerLayer(
                  markers: polygonPoints.asMap().entries.map((e) {
                    return Marker(
                      point: e.value,
                      width: 44,
                      height: 44,
                      alignment: Alignment.topCenter,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Colors.green,
                            size: 30,
                          ),
                          Positioned(
                            top: -2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                "${e.key + 1}",
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),

              if (polygonPoints.length >= 2)
                PolygonLayer(
                  polygons: [
                    Polygon(
                      points: polygonPoints,
                      color: Colors.green.withOpacity(.3),
                      borderColor: Colors.green,
                      borderStrokeWidth: 2,
                    ),
                  ],
                ),
            ],
          ),

          if (isCircleConfirmed && !isPreviewMode && !widget.viewOnly)
            Positioned(
              top: 16,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  type == LocationType.office
                      ? "Please click the area of your office"
                      : "Please click the area of your site",
                  style: const TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

          if (!isPreviewMode && !widget.viewOnly)
            Positioned(
              right: 8,
              top: 100,
              child: Container(
                width: 120,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: polygonPoints.asMap().entries.map((e) {
                    return ListTile(
                      dense: true,
                      title: Text("Point ${e.key + 1}"),
                      onTap: () => _showPointOptions(e.key),
                    );
                  }).toList(),
                ),
              ),
            ),

          if (!widget.viewOnly)
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Column(
                children: [
                  if (!isCircleConfirmed) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.remove),
                          onPressed: radius > 10
                              ? () => setState(() => radius -= 10)
                              : null,
                        ),
                        Text("Radius: ${radius.toInt()} m"),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: () => setState(() => radius += 10),
                        ),
                      ],
                    ),
                    PrimaryActionButton(
                      label: 'Confirm Area',
                      onPressed: circleCenter == null
                          ? null
                          : () => setState(() => isCircleConfirmed = true),
                    ),
                  ] else if (!isPreviewMode) ...[
                    PrimaryActionButton(
                      label: 'Preview',
                      onPressed: polygonPoints.length < 3
                          ? null
                          : () => setState(() => isPreviewMode = true),
                      // child: const Text("Preview"),la
                    ),
                  ] else ...[
                    PrimaryActionButton(
                      label: 'Confirm',
                      onPressed: () {
                        final payload = _buildPayload();
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => PolygonResultScreen(
                              payload: payload,
                              // locationName: widget.locationName!,
                            ),
                          ),
                        );
                      },
                      // child: const Text("Confirm"),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}
