import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class SavedLocationPreviewScreen extends StatelessWidget {
  final String imagePath;
  final String locationName;
  final String locationType;

  const SavedLocationPreviewScreen({
    super.key,
    required this.imagePath,
    required this.locationName,
    required this.locationType,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Palette.whiteColor,
      appBar: AppBar(
        backgroundColor: Palette.whiteColor,
        scrolledUnderElevation: 0,
        title: Text(
          "Saved Location Preview",
          style: AppTheme.headingStyle(context),
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// IMAGE PREVIEW
              Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  height:
                      MediaQuery.of(context).size.height *
                      0.55, // ✅ bounded height
                  decoration: BoxDecoration(
                    color: Palette.whiteColor,
                    border: Border.all(color: Colors.grey.shade200),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: InteractiveViewer(
                          minScale: 1,
                          maxScale: 4,
                          child: Image.file(
                            File(imagePath),
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      /// Zoom hint
                      Positioned(
                        bottom: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.6),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.zoom_in,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Pinch to zoom",
                                style: AppTheme.bodycontentStyle(
                                  context,
                                ).copyWith(color: Palette.whiteColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              /// DETAILS PANEL
              Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Palette.whiteColor,
                  border: Border.all(color: Colors.grey.shade200),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(locationName, style: AppTheme.headingStyle(context)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          locationType == "office"
                              ? Icons.business
                              : Icons.location_on,
                          size: 18,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          locationType.toUpperCase(),
                          style: AppTheme.bodycontentStyle(
                            context,
                          ).copyWith(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "This image represents the fixed map area selected during location setup.",
                      style: AppTheme.bodycontentStyle(
                        context,
                      ).copyWith(color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
