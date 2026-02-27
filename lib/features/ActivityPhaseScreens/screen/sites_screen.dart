import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/map_screen.dart';
import 'package:geolocationpro/providers/saved_locations_provider.dart';

import '../models/user_role.dart';
import '../provider/user_role_provider.dart';
import '../provider/manager_provider.dart';

class SitesScreen extends ConsumerWidget {
  const SitesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(roleProvider);
    final allLocations = ref.watch(savedLocationsProvider);
    final managers = ref.watch(managerProvider);

    /// ✅ ONLY SITE LOCATIONS
    final sites = allLocations
        .where((loc) => loc.type.toLowerCase() == "site")
        .toList();

    if (sites.isEmpty) {
      return const Scaffold(body: Center(child: Text("No sites available")));
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Sites")),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1,
        ),
        itemCount: sites.length,
        itemBuilder: (context, index) {
          final site = sites[index];

          bool assignedToManager = false;
          if (role == UserRole.manager) {
            assignedToManager = managers.any(
              (m) => m.assignedSiteIds.contains(site.id),
            );
          }

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MapScreen(
                    locationName: site.id,
                    payload: site.payload,
                    viewOnly: true,
                  ),
                ),
              );
            },
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: role == UserRole.manager && assignedToManager
                          ? Colors.green
                          : Colors.grey.shade300,
                      width: 2,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.file(
                      File(site.previewImage),
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                ),

                Positioned(
                  left: 8,
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      site.id,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),

                /// ✏️ ADMIN EDIT
                if (role == UserRole.admin)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MapScreen(
                              locationName: site.id,
                              payload: site.payload,
                              viewOnly: false,
                              // isEdit: true,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(blurRadius: 4, color: Colors.black26),
                          ],
                        ),
                        child: const Icon(Icons.edit, size: 16),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
