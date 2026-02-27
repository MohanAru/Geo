import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/common/commonButon.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/saved_locations_preview_screen.dart';
import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/widgets/saved_locations_horizontal_list.dart';
import 'package:geolocationpro/providers/location_type_provider.dart';
import 'package:geolocationpro/providers/saved_locations_provider.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';
import 'map_screen.dart';
import 'location_name_screen.dart';

@RoutePage()
class LocationTypeScreen extends ConsumerWidget {
  const LocationTypeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedType = ref.watch(locationTypeProvider);
    final savedLocations = ref.watch(savedLocationsProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Palette.whiteColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Palette.whiteColor,
        title: Text("Select Location", style: AppTheme.headingStyle(context)),
        centerTitle: true,
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: PrimaryActionButton(
          label: 'Proceed',
          icon: Icons.arrow_forward,
          onPressed: selectedType == null
              ? null
              : () {
                  // context.pushRoute(SavedLocationsPreviewRoute());
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LocationNameScreen(
                        onContinue: (locationName) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  MapScreen(locationName: locationName),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ---------------- SELECT TYPE ----------------
            Text(
              "Choose Location Type",
              style: AppTheme.headingStyle(context).copyWith(fontSize: 16),
            ),

            const SizedBox(height: 6),

            Text(
              "Select for which location you want to fix the map",
              style: AppTheme.bodycontentStyle(
                context,
              ).copyWith(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            _optionCard(
              context,
              title: "Office",
              subtitle: "Permanent company location",
              icon: Icons.business,
              selected: selectedType == LocationType.office,
              onTap: () => ref.read(locationTypeProvider.notifier).state =
                  LocationType.office,
            ),

            const SizedBox(height: 14),

            _optionCard(
              context,
              title: "Site",
              subtitle: "Temporary work location",
              icon: Icons.construction,
              selected: selectedType == LocationType.site,
              onTap: () => ref.read(locationTypeProvider.notifier).state =
                  LocationType.site,
            ),

            const SizedBox(height: 80),

            /// ---------------- SAVED LOCATIONS ----------------
            Text(
              "Saved Locations",
              style: AppTheme.headingStyle(context).copyWith(fontSize: 16),
            ),
            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: SavedLocationsHorizontalList(locations: savedLocations),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _optionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final scheme = Theme.of(context).colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected
              ? scheme.primaryContainer
              : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? scheme.primary : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            if (selected)
              BoxShadow(
                color: scheme.primary.withOpacity(0.15),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: scheme.primary.withOpacity(0.1),
              child: Icon(icon, color: scheme.primary),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.bodycontentStyle(
                      context,
                    ).copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTheme.bodycontentStyle(
                      context,
                    ).copyWith(color: Colors.grey),
                  ),
                ],
              ),
            ),

            Icon(
              selected ? Icons.check_circle : Icons.radio_button_unchecked,
              color: selected ? scheme.primary : Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
