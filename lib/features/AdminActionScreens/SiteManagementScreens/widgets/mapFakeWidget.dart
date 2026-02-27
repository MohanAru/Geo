import 'dart:math';

import 'package:flutter/material.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/Models/siteModels.dart';

class SiteFakeMapView extends StatelessWidget {
  final SiteModel site;

  const SiteFakeMapView({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: CustomPaint(painter: _SiteBoundaryPainter(site)),
      ),
    );
  }
}

class _SiteBoundaryPainter extends CustomPainter {
  final SiteModel site;

  _SiteBoundaryPainter(this.site);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // -------------------------------
    // 1️⃣ Calculate max distance (meters)
    // -------------------------------
    double maxDistanceMeters = site.circleRadius;

    for (final p in site.polygons) {
      final d = _distanceMeters(site.circleLat, site.circleLng, p.lat, p.lng);
      maxDistanceMeters = max(maxDistanceMeters, d);
    }

    // -------------------------------
    // 2️⃣ Scale so everything fits
    // -------------------------------
    final metersToPixels = (size.width * 0.45) / maxDistanceMeters;

    // -------------------------------
    // 🔵 FENCE CIRCLE
    // -------------------------------
    final radiusPx = site.circleRadius * metersToPixels;

    final fenceFill = Paint()
      ..color = Colors.blue.withOpacity(0.12)
      ..style = PaintingStyle.fill;

    final fenceBorder = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radiusPx, fenceFill);
    canvas.drawCircle(center, radiusPx, fenceBorder);

    // -------------------------------
    // 🔵 CENTER POINT
    // -------------------------------
    canvas.drawCircle(center, 5, Paint()..color = Colors.blueAccent);

    // -------------------------------
    // 🔺 POLYGON LINES (KEY FIX)
    // -------------------------------
    if (site.polygons.length >= 2) {
      final linePaint = Paint()
        ..color = Colors.red
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke;

      for (int i = 0; i < site.polygons.length; i++) {
        final current = site.polygons[i];
        final next = site.polygons[(i + 1) % site.polygons.length];

        final p1 =
            center + _latLngToOffset(current.lat, current.lng, metersToPixels);

        final p2 = center + _latLngToOffset(next.lat, next.lng, metersToPixels);

        canvas.drawLine(p1, p2, linePaint);
      }
    }

    // -------------------------------
    // 🔴 POLYGON VERTEX DOTS
    // -------------------------------
    final pointPaint = Paint()..color = Colors.red;

    for (final p in site.polygons) {
      final offset = _latLngToOffset(p.lat, p.lng, metersToPixels);
      canvas.drawCircle(center + offset, 4, pointPaint);
    }

    // -------------------------------
    // 🧭 NORTH INDICATOR
    // -------------------------------
    final tp = TextPainter(
      text: const TextSpan(
        text: "N",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(center.dx - tp.width / 2, 6));
  }

  // ----------------------------------
  // LAT/LNG → OFFSET (meters → pixels)
  // ----------------------------------
  Offset _latLngToOffset(double lat, double lng, double scale) {
    const metersPerDegreeLat = 111320.0;
    final metersPerDegreeLng = 111320.0 * cos(site.circleLat * pi / 180);

    final dx = (lng - site.circleLng) * metersPerDegreeLng * scale;
    final dy = (site.circleLat - lat) * metersPerDegreeLat * scale;

    return Offset(dx, dy);
  }

  // ----------------------------------
  // Distance between 2 lat/lng points
  // ----------------------------------
  double _distanceMeters(double lat1, double lng1, double lat2, double lng2) {
    const metersPerDegreeLat = 111320.0;
    final metersPerDegreeLng = 111320.0 * cos(lat1 * pi / 180);

    final dx = (lng2 - lng1) * metersPerDegreeLng;
    final dy = (lat2 - lat1) * metersPerDegreeLat;

    return sqrt(dx * dx + dy * dy);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
