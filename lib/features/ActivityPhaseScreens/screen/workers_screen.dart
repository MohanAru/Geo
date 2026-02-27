// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod/src/framework.dart';

// import '../provider/worker_provider.dart';
// import 'assign_worker_sites_screen.dart';

// class WorkersScreen extends ConsumerWidget {
//   const WorkersScreen({super.key});

//   ProviderListenable<dynamic> get workerProvider => null;

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final workers = ref.watch(workerProvider);

//     return Scaffold(
//       appBar: AppBar(title: const Text("Workers")),
//       body: ListView.builder(
//         itemCount: workers.length,
//         itemBuilder: (context, index) {
//           final worker = workers[index];

//           return Card(
//             child: ListTile(
//               leading: const CircleAvatar(child: Icon(Icons.badge)),
//               title: Text(worker.name),
//               subtitle: Text(worker.email),
//               trailing: Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   IconButton(
//                     icon: const Icon(Icons.map),
//                     tooltip: "Assign Sites",
//                     onPressed: () {
//                       Navigator.push(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) =>
//                               AssignWorkerSitesScreen(worker: worker),
//                         ),
//                       );
//                     },
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.delete, color: Colors.red),
//                     onPressed: () {
//                       ref.read(workerProvider.notifier).deleteWorker(worker.id);
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
