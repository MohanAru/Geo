// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import '../repositories/offline_repo.dart';

// class SyncService {
//   final OfflineRepository repo;
//   final Dio dio;

//   SyncService({required this.repo, Dio? client}) : dio = client ?? Dio();

//   Future<void> syncAll() async {
//     final points = repo.getAllPoints();
//     if (points.isEmpty) return;

//     final payload = points.map((p) => p.toJson()).toList();

//     try {
//       // Replace with your backend endpoint
//       final resp = await dio.post(
//         'https://example.com/api/locations/batch',
//         data: {'points': payload},
//       );
//       if (resp.statusCode == 200) {
//         // For simplicity, clear all
//         await repo.clearAll();
//       }
//     } catch (e) {
//       debugPrint('sync failed: $e');
//       // keep points to retry later
//     }
//   }
// }
