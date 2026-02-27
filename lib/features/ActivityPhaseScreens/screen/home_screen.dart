// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:geolocationpro/features/AdminActionScreens/SiteManagementScreens/location_type_screen.dart';

// import '../models/user_role.dart';
// import '../provider/user_role_provider.dart';
// import 'sites_screen.dart';
// import 'managers_screen.dart';
// import 'workers_screen.dart';

// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final role = ref.watch(roleProvider);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Home"),
//         actions: [
//           DropdownButton<UserRole>(
//             value: role,
//             underline: const SizedBox(),
//             onChanged: (r) {
//               if (r != null) {
//                 ref.read(roleProvider.notifier).state = r;
//               }
//             },
//             items: const [
//               DropdownMenuItem(
//                 value: UserRole.admin,
//                 child: Text("Admin Management"),
//               ),
//               DropdownMenuItem(value: UserRole.manager, child: Text("Manager")),
//               DropdownMenuItem(value: UserRole.worker, child: Text("Worker")),
//             ],
//           ),
//           const SizedBox(width: 12),
//         ],
//       ),

//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             /// 🔹 BLOCKS (hidden for Worker)
//             if (role != UserRole.worker)
//               GridView.count(
//                 shrinkWrap: true,
//                 crossAxisCount: 2,
//                 mainAxisSpacing: 12,
//                 crossAxisSpacing: 12,
//                 children: [
//                   _block(
//                     context,
//                     title: "Sites",
//                     onTap: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(builder: (_) => const SitesScreen()),
//                       );
//                     },
//                   ),
//                   _block(
//                     context,
//                     title: "Managers",
//                     onTap: role == UserRole.admin
//                         ? () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => const ManagersScreen(),
//                               ),
//                             );
//                           }
//                         : null,
//                   ),
//                   _block(
//                     context,
//                     title: "Workers",
//                     onTap: role == UserRole.admin
//                         ? () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => const WorkersScreen(),
//                               ),
//                             );
//                           }
//                         : null,
//                   ),
//                   _block(
//                     context,
//                     title: "Attendance",
//                     onTap: () {
//                       // TODO: future
//                     },
//                   ),
//                 ],
//               ),

//             const SizedBox(height: 20),

//             /// 🔹 SITE MANAGEMENT BUTTON (Admin only)
//             if (role == UserRole.admin)
//               SizedBox(
//                 width: double.infinity,
//                 height: 48,
//                 child: ElevatedButton(
//                   child: const Text("Site Management"),
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => const LocationTypeScreen(),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//             /// 🔹 WORKER CHECK-IN ONLY
//             if (role == UserRole.worker)
//               Expanded(
//                 child: Center(
//                   child: Card(
//                     elevation: 4,
//                     child: Padding(
//                       padding: const EdgeInsets.all(24),
//                       child: Column(
//                         mainAxisSize: MainAxisSize.min,
//                         children: const [
//                           Icon(Icons.location_on, size: 40),
//                           SizedBox(height: 12),
//                           Text("Check-In", style: TextStyle(fontSize: 18)),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _block(
//     BuildContext context, {
//     required String title,
//     VoidCallback? onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       child: Card(
//         elevation: 3,
//         child: Center(
//           child: Text(
//             title,
//             style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//           ),
//         ),
//       ),
//     );
//   }
// }
