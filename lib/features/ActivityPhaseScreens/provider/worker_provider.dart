import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocationpro/features/ActivityPhaseScreens/models/worker_model.dart';

Color workerStatusColor(WorkerStatus status) {
  switch (status) {
    case WorkerStatus.working:
      return Colors.green;
    case WorkerStatus.pendingApproval:
      return Colors.orange;
    case WorkerStatus.approved:
      return Colors.blue;
    case WorkerStatus.rejected:
      return Colors.red;
    case WorkerStatus.notCheckedIn:
      return Colors.grey;
  }
}

String workerStatusText(WorkerStatus status) {
  switch (status) {
    case WorkerStatus.working:
      return "WORKING";
    case WorkerStatus.pendingApproval:
      return "PENDING";
    case WorkerStatus.approved:
      return "APPROVED";
    case WorkerStatus.rejected:
      return "REJECTED";
    case WorkerStatus.notCheckedIn:
      return "NOT CHECKED-IN";
  }
}

final adminWorkersProvider =
    StateNotifierProvider<AdminWorkersNotifier, List<Worker>>(
      (ref) => AdminWorkersNotifier(),
    );

class AdminWorkersNotifier extends StateNotifier<List<Worker>> {
  AdminWorkersNotifier()
    : super([
        Worker(
          id: "1",
          employeeCode: "EMP001",
          name: "Ramesh Kumar",
          siteName: "Prestige Lake View",
          status: WorkerStatus.working,
          checkInTime: DateTime.now().subtract(const Duration(hours: 3)),
        ),
        Worker(
          id: "2",
          employeeCode: "EMP002",
          name: "Suresh",
          siteName: "Brigade Road",
          status: WorkerStatus.pendingApproval,
          checkInTime: DateTime.now().subtract(const Duration(hours: 5)),
        ),
        Worker(
          id: "3",
          employeeCode: "EMP003",
          name: "Mahesh",
          siteName: "Whitefield",
          status: WorkerStatus.notCheckedIn,
        ),
        Worker(
          id: "4",
          employeeCode: "EMP004",
          name: "Arun",
          siteName: "Electronic City",
          status: WorkerStatus.approved,
          checkInTime: DateTime.now().subtract(const Duration(hours: 7)),
        ),
      ]);
}
