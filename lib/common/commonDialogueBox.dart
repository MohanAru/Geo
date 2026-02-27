import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

Future<bool> showCheckoutConfirmDialog(BuildContext context) async {
  return await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            titleTextStyle: AppTheme.bodyTitle(context),
            title: Text(
              'Confirm Check-out',
              style: AppTheme.headingStyle(
                context,
              ).copyWith(color: Palette.activeRed),
            ),
            content: Text(
              'Are you sure you want to check out?\n'
              'Location tracking will be stopped.',
              style: AppTheme.bodycontentStyle(context),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  'Cancel',
                  style: AppTheme.bodycontentStyle(
                    context,
                  ).copyWith(color: Palette.redColor),
                ),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(
                  'Confirm',
                  style: AppTheme.bodycontentStyle(
                    context,
                  ).copyWith(color: Palette.blueColor),
                ),
              ),
            ],
          );
        },
      ) ??
      false;
}
