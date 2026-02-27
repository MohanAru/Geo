import 'package:flutter/material.dart';
import 'package:geolocationpro/models/location_poinst.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

String formatDate(DateTime time) {
  return "${time.day.toString().padLeft(2, '0')}-"
      "${time.month.toString().padLeft(2, '0')}-"
      "${time.year}  "
      "${time.hour.toString().padLeft(2, '0')}:"
      "${time.minute.toString().padLeft(2, '0')}:"
      "${time.second.toString().padLeft(2, '0')}";
}

void showPointDetails(BuildContext context, LocationPoint loc) {
  showModalBottomSheet(
    context: context,
    builder: (_) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Location Details",
              style: AppTheme.bodyTitle(
                context,
              ).copyWith(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            _detailRow("Latitude", loc.latitude.toString(), context),
            _detailRow("Longitude", loc.longitude.toString(), context),
            _detailRow("Altitude", "${loc.altitude} m", context),
            _detailRow("Time", formatDate(loc.timestamp), context),
            _detailRow("Source", loc.source, context),

            const SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}

Widget _detailRow(String title, String value, BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTheme.bodyTitle(
            context,
          ).copyWith(fontWeight: FontWeight.bold),
        ),
        Text(value, style: AppTheme.bodyTitle(context).copyWith(fontSize: 14)),
      ],
    ),
  );
  // return Padding(
  //   padding: const EdgeInsets.symmetric(vertical: 4),
  //   child: Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       Text(
  //         title,
  //         style: AppTheme.bodyTitle(
  //           context,
  //         ).copyWith(fontWeight: FontWeight.bold),
  //       ),
  //       Text(value),
  //     ],
  //   ),
  // );
}
