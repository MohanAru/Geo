import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocationpro/features/ActivityPhaseScreens/models/worker_model.dart';
import 'package:geolocationpro/features/ActivityPhaseScreens/provider/worker_provider.dart';

class AdminWorkersScreen extends ConsumerWidget {
  const AdminWorkersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workers = ref.watch(adminWorkersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Workers Attendance")),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: workers.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final worker = workers[index];

          return _WorkerCard(worker: worker);
        },
      ),
    );
  }
}

class _WorkerCard extends StatelessWidget {
  final Worker worker;

  const _WorkerCard({required this.worker});

  @override
  Widget build(BuildContext context) {
    final statusColor = workerStatusColor(worker.status);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${worker.name} (${worker.employeeCode})",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  workerStatusText(worker.status),
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          /// Site
          Text(
            "Site: ${worker.siteName}",
            style: const TextStyle(fontSize: 14),
          ),

          const SizedBox(height: 6),

          /// Check-in time
          if (worker.checkInTime != null)
            Text(
              "Check-in: ${_formatTime(worker.checkInTime!)}",
              style: const TextStyle(color: Colors.black54),
            ),

          const SizedBox(height: 12),

          /// Actions
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () {}, child: const Text("VIEW")),
              TextButton(onPressed: () {}, child: const Text("MAP")),
              if (worker.status == WorkerStatus.pendingApproval)
                ElevatedButton(onPressed: () {}, child: const Text("APPROVE")),
            ],
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime t) =>
      "${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}";
}
