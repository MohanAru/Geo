import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

enum ToastType { success, error, info, warning }

void showCustomToast({
  required BuildContext context,
  required String message,
  required ToastType type,
}) {
  IconData icon;
  Color background;

  switch (type) {
    case ToastType.success:
      icon = Icons.check_circle_outline;
      background = Colors.green;
      break;
    case ToastType.error:
      icon = Icons.error_outline;
      background = Colors.red;
      break;
    case ToastType.info:
      icon = Icons.info_outline;
      background = Colors.blue;
      break;
    case ToastType.warning:
      icon = Icons.warning_amber_sharp;
      background = Colors.yellow;
      break;
  }

  toastification.show(
    context: context,
    title: Text(message, style: TextStyle(color: Colors.white)),
    autoCloseDuration: const Duration(seconds: 3),
    backgroundColor: background,
    icon: Icon(icon, color: Colors.white),
    showProgressBar: true,
    alignment: Alignment.bottomCenter,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    borderRadius: BorderRadius.circular(12),
  );
}
