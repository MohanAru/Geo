import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/userRole.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/homeMainScreen.dart';
import 'package:geolocationpro/features/WorkerBasedScreens/ManagerWorkersFetchScreen/Models/workersFetchModel.dart';

final myWorkersProvider = FutureProvider<List<ManagerWorker>>((ref) async {
  // Simulate API delay
  await Future.delayed(const Duration(milliseconds: 700));

  final role = ref.watch(selectedUserRoleProvider);
  debugPrint('🔍 Fetching workers for role: $role');

  /// 🔹 MASTER LIST (Admin gets everything)
  final allWorkers = <ManagerWorker>[
    ManagerWorker(
      userId: 201,
      employeeCode: 'WRK201',
      name: 'Ravi Kumar',
      mobile: '9876543210',
      isActive: true,
      attendanceStatus: WorkerAttendanceStatus.checkedIn,
      currentSiteName: 'Prestige Lake View',
    ),
    ManagerWorker(
      userId: 202,
      employeeCode: 'WRK202',
      name: 'Mahesh S',
      mobile: '9988776655',
      isActive: true,
      attendanceStatus: WorkerAttendanceStatus.notCheckedIn,
      currentSiteName: null,
    ),
    ManagerWorker(
      userId: 203,
      employeeCode: 'WRK203',
      name: 'Arun Raj',
      mobile: '9123456789',
      isActive: false,
      attendanceStatus: WorkerAttendanceStatus.checkedOut,
      currentSiteName: 'Electronic City',
    ),
    ManagerWorker(
      userId: 204,
      employeeCode: 'WRK204',
      name: 'Suresh B',
      mobile: '9012345678',
      isActive: true,
      attendanceStatus: WorkerAttendanceStatus.checkedIn,
      currentSiteName: 'Whitefield',
    ),
    ManagerWorker(
      userId: 205,
      employeeCode: 'WRK205',
      name: 'Karthik M',
      mobile: '8899776655',
      isActive: true,
      attendanceStatus: WorkerAttendanceStatus.notCheckedIn,
      currentSiteName: 'Manyata Tech Park',
    ),
  ];

  /// 🔹 ROLE BASED FILTERING
  switch (role) {
    case UserRole.admin:
      // Admin sees everyone
      return allWorkers;

    case UserRole.manager:
      // Manager sees only assigned workers (dummy filter for now)
      return allWorkers.where((w) => w.userId <= 203).toList();

    default:
      return [];
  }
});
