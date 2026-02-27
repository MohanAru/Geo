import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/common/commonButon.dart';
import 'package:geolocationpro/providers/saved_locations_provider.dart';
import 'package:latlong2/latlong.dart';
import 'package:path_provider/path_provider.dart';

class PolygonResultScreen extends ConsumerWidget {
  final Map<String, dynamic> payload;

  PolygonResultScreen({super.key, required this.payload});

  final GlobalKey _previewKey = GlobalKey();

  Future<String> _captureSnapshot() async {
    final boundary =
        _previewKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

    final ui.Image image = await boundary.toImage(pixelRatio: 2.5);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

    final bytes = byteData!.buffer.asUint8List();

    final dir = await getApplicationDocumentsDirectory();
    final file = File(
      "${dir.path}/location_${DateTime.now().millisecondsSinceEpoch}.png",
    );

    await file.writeAsBytes(bytes);
    return file.path;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final circle = payload["circle"];
    final polygon = payload["polygon"] as List;

    final circleCenter = LatLng(circle["latitude"], circle["longitude"]);

    final polygonPoints = polygon
        .map<LatLng>((p) => LatLng(p["latitude"], p["longitude"]))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Preview Area")),
      body: Column(
        children: [
          Expanded(
            child: RepaintBoundary(
              key: _previewKey,
              child: FlutterMap(
                options: MapOptions(
                  initialCenter: circleCenter,
                  initialZoom: 19,
                  interactionOptions: const InteractionOptions(
                    flags: InteractiveFlag.none,
                  ),
                ),
                children: [
                  TileLayer(
                    urlTemplate:
                        "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                    userAgentPackageName: "com.example.office_geo_app",
                  ),

                  CircleLayer(
                    circles: [
                      CircleMarker(
                        point: circleCenter,
                        radius: circle["radius"].toDouble(),
                        useRadiusInMeter: true,
                        color: Colors.blue.withOpacity(.3),
                        borderColor: Colors.blue,
                        borderStrokeWidth: 2,
                      ),
                    ],
                  ),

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
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: PrimaryActionButton(
              onPressed: () async {
                final imagePath = await _captureSnapshot();

                ref
                    .read(savedLocationsProvider.notifier)
                    .add(payload: payload, previewImage: imagePath);

                Navigator.popUntil(context, (route) => route.isFirst);
              },
              // child: const Text("Confirm & Save"),
              label: 'Confirm & Save',
            ),
          ),
        ],
      ),
    );
  }
}
