import 'package:flutter/material.dart';
import 'package:geolocationpro/common/commonButon.dart';
import 'package:geolocationpro/features/AdminActionScreens/AdminAssigningScreens/workerManagerAssignScreen/Models/wokersManagerModel.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class WorkerManagerAssignmentScreen extends StatefulWidget {
  const WorkerManagerAssignmentScreen({super.key});

  @override
  State<WorkerManagerAssignmentScreen> createState() =>
      _WorkerManagerAssignmentScreenState();
}

class _WorkerManagerAssignmentScreenState
    extends State<WorkerManagerAssignmentScreen> {
  Worker? selectedWorker;
  Manager? selectedManager;
  final Set<String> selectedWorkerIds = {};

  // -----------------------------
  // Dummy API data
  // -----------------------------
  final List<Worker> workers = [
    Worker(
      id: 'W1',
      name: 'Ramesh',
      role: 'Technician',
      assignedManagerId: 'M1',
      status: null,
    ),
    Worker(
      id: 'W2',
      name: 'Suresh',
      role: 'Delivery',
      assignedManagerId: null,
      status: null,
    ),
    Worker(
      id: 'W3',
      name: 'Mahesh',
      role: 'Site Engineer',
      assignedManagerId: 'M2',
      status: null,
    ),
  ];

  final List<Manager> managers = [
    Manager(id: 'M1', name: 'Surendar H', department: 'Operations'),
    Manager(id: 'M2', name: 'John Doe', department: 'Logistics'),
    Manager(id: 'M3', name: 'Anand Kumar', department: 'Projects'),
  ];

  void _onWorkerSelect(Worker worker) {
    setState(() {
      selectedWorker = worker;
      selectedManager = managers.firstWhere(
        (m) => m.id == worker.assignedManagerId,
        // orElse: () => null,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          'Worker → Manager Assignment',
          style: AppTheme.bodyTitle(context),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: Column(
        children: [
          // ===============================
          // 🔹 MAIN CONTENT (SPLIT VIEW)
          // ===============================
          Expanded(
            child: Row(
              children: [
                // ===============================
                // 🔹 MANAGERS LIST (LEFT)
                // ===============================
                Expanded(
                  flex: 4,
                  child: Container(
                    color: Colors.blue.shade50,
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.supervisor_account,
                              color: Colors.blue,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Managers',
                              style: AppTheme.headingStyle(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Select a manager',
                          style: AppTheme.bodycontentStyle(
                            context,
                          ).copyWith(color: Colors.grey),
                        ),
                        const SizedBox(height: 12),

                        // 🔽 Scrollable Managers List
                        Expanded(
                          child: ListView.separated(
                            itemCount: managers.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final manager = managers[index];
                              final isSelected =
                                  selectedManager?.id == manager.id;

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedManager = manager;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? Colors.blue.shade100
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.blue
                                          : Colors.grey.shade300,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        manager.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        manager.department,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ===============================
                // 🔹 VERTICAL DIVIDER
                // ===============================
                Container(width: 1, color: Colors.grey.shade300),

                // ===============================
                // 🔹 WORKERS LIST (RIGHT)
                // ===============================
                Expanded(
                  flex: 6,
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.groups, color: Colors.orange),
                            const SizedBox(width: 8),
                            Text(
                              'Workers',
                              style: AppTheme.headingStyle(context),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          selectedManager == null
                              ? 'Select a manager to assign workers'
                              : 'Assign workers to ${selectedManager!.name}',
                          style: AppTheme.bodycontentStyle(
                            context,
                          ).copyWith(color: Colors.grey),
                        ),
                        const SizedBox(height: 12),

                        // 🔽 Scrollable Workers List
                        Expanded(
                          child: selectedManager == null
                              ? const Center(child: Text('No manager selected'))
                              : ListView.separated(
                                  itemCount: workers.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 8),
                                  itemBuilder: (context, index) {
                                    final worker = workers[index];

                                    // 🔒 Assigned to some OTHER manager → locked
                                    final isLocked =
                                        worker.assignedManagerId != null &&
                                        worker.assignedManagerId !=
                                            selectedManager!.id;

                                    // ✅ Selected for THIS assignment
                                    final isSelected = selectedWorkerIds
                                        .contains(worker.id);

                                    return GestureDetector(
                                      onTap: isLocked
                                          ? null
                                          : () {
                                              setState(() {
                                                if (isSelected) {
                                                  selectedWorkerIds.remove(
                                                    worker.id,
                                                  );
                                                } else {
                                                  selectedWorkerIds.add(
                                                    worker.id,
                                                  );
                                                }
                                              });
                                            },
                                      child: Container(
                                        padding: const EdgeInsets.all(14),
                                        decoration: BoxDecoration(
                                          color: isLocked
                                              ? Colors.grey.shade200
                                              : isSelected
                                              ? Colors.orange.shade50
                                              : Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: isLocked
                                                ? Colors.grey
                                                : isSelected
                                                ? Colors.orange
                                                : Colors.grey.shade300,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Icon(
                                              isLocked
                                                  ? Icons.lock
                                                  : Icons.person,
                                              color: isLocked
                                                  ? Colors.grey
                                                  : Colors.orange,
                                            ),
                                            const SizedBox(width: 12),

                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    worker.name,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                                  ),
                                                  Text(
                                                    worker.role,
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      color: Colors.grey,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Right indicator
                                            if (isLocked)
                                              const Text(
                                                'Assigned',
                                                style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12,
                                                ),
                                              )
                                            else if (isSelected)
                                              const Icon(
                                                Icons.check_circle,
                                                color: Colors.orange,
                                              ),
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ===============================
          // 🔹 SAVE BUTTON (FIXED)
          // ===============================
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: PrimaryActionButton(
                  label: 'Save Assignment',
                  icon: Icons.save,
                  onPressed:
                      selectedManager == null || selectedWorkerIds.isEmpty
                      ? null
                      : () {
                          final payload = {
                            "managerId": selectedManager!.id,
                            "workerIds": selectedWorkerIds.toList(),
                          };

                          debugPrint(
                            'Worker → Manager Assignment Payload: $payload',
                          );

                          // POST /user-manager-assignment
                        },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
