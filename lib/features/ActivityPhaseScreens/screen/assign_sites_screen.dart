import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/providers/saved_locations_provider.dart';

import '../provider/manager_provider.dart';

import '../models/manager_model.dart';

class AssignSitesScreen extends ConsumerWidget {
  final ManagerModel manager;

  const AssignSitesScreen({super.key, required this.manager});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sites = ref.watch(savedLocationsProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Assign Sites – ${manager.name}")),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: sites.map((site) {
          final assigned = manager.assignedSiteIds.contains(site.id);

          return Card(
            color: assigned ? Colors.green.shade50 : null,
            child: ListTile(
              leading: Image.file(
                File(site.previewImage),
                width: 60,
                fit: BoxFit.cover,
              ),
              title: Text(site.id),
              subtitle: Text(site.type),
              trailing: Checkbox(
                value: assigned,
                onChanged: (_) {
                  ref
                      .read(managerProvider.notifier)
                      .toggleSiteAssignment(manager.id, site.id);
                },
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
