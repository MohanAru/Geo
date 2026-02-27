import 'package:flutter/material.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/siteEngineersModels.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

/// ---------------------------------------------------------------------------
/// SUMMARY GRID
/// ---------------------------------------------------------------------------
class SummaryGrid extends StatelessWidget {
  final Summary summary;

  const SummaryGrid({super.key, required this.summary});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.2,
      children: [
        _tile("On-Site", summary.onSiteTime, Icons.work, context),
        _tile("Travel", summary.travelTime, Icons.directions, context),
        _tile("Break", summary.breakTime, Icons.free_breakfast, context),
        _tile(
          "Distance",
          "${summary.totalDistanceKm.toStringAsFixed(2)} km",
          Icons.map,
          context,
        ),
      ],
    );
  }

  Widget _tile(
    String label,
    String value,
    IconData icon,
    BuildContext context,
  ) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTheme.bodycontentStyle(
                context,
              ).copyWith(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: AppTheme.bodycontentStyle(
                context,
              ).copyWith(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

/// ---------------------------------------------------------------------------
/// TIMELINE
/// ---------------------------------------------------------------------------
class TimelineWidget extends StatelessWidget {
  final List<TimelineItem> timeline;

  const TimelineWidget({super.key, required this.timeline});

  @override
  Widget build(BuildContext context) {
    if (timeline.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Text(
            "No activity recorded yet",
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: timeline.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (_, index) {
        final item = timeline[index];

        return ListTile(
          leading: Icon(_icon(item.type), color: Colors.blue),
          title: Text(_title(item), style: AppTheme.bodycontentStyle(context)),
          subtitle: _subtitle(item) != null
              ? Text(
                  _subtitle(item)!,
                  style: AppTheme.bodycontentStyle(context),
                )
              : null,
        );
      },
    );
  }

  IconData _icon(String type) {
    switch (type) {
      case "CHECK_IN":
        return Icons.login;
      case "TRAVEL":
        return Icons.directions_car;
      case "SITE_ENTRY":
        return Icons.location_on;
      case "BREAK":
        return Icons.free_breakfast;
      default:
        return Icons.timeline;
    }
  }

  String _title(TimelineItem item) {
    switch (item.type) {
      case "TRAVEL":
        return "Travel (${item.from} → ${item.to})";
      case "SITE_ENTRY":
        return "Entered Site";
      case "CHECK_IN":
        return "Checked In";
      case "BREAK":
        return "Break";
      default:
        return item.type.replaceAll("_", " ");
    }
  }

  String? _subtitle(TimelineItem item) {
    if (item.time != null) return item.time;
    if (item.startTime != null && item.endTime != null) {
      return "${item.startTime} - ${item.endTime}";
    }
    return null;
  }
}
