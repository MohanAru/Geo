import 'package:flutter/material.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/Models/siteModels.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/widgets/mapFakeWidget.dart';

class SitePreviewScreen extends StatelessWidget {
  final SiteModel site;

  const SitePreviewScreen({super.key, required this.site});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Site Preview')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 SITE BASIC INFO
            _infoTile("Site ID", site.siteId),
            _infoTile("Site Name", site.siteName),
            _infoTile("Site Type", site.siteType),

            // _infoTile("Created On", site.createdDate),
            const SizedBox(height: 16),

            /// 🔹 MAP-LIKE PREVIEW
            Text(
              "Site Boundary Preview",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),

            SiteFakeMapView(site: site),

            const SizedBox(height: 24),

            /// 🔹 RAW COORDINATES (OPTIONAL)
            Text("Coordinates", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),

            _infoTile("Center", "Lat ${site.circleLat}, Lng ${site.circleLng}"),
            _infoTile("Radius", "${site.circleRadius} meters"),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
