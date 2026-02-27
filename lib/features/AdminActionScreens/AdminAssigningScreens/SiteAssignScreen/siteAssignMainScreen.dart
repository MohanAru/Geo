import 'package:flutter/material.dart';
import 'package:geolocationpro/common/commonButon.dart';
import 'package:geolocationpro/features/AdminActionScreens/AdminAssigningScreens/SiteAssignScreen/Models/managerSiteModel.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class ManagerSiteAssignmentScreen extends StatefulWidget {
  const ManagerSiteAssignmentScreen({super.key});

  @override
  State<ManagerSiteAssignmentScreen> createState() =>
      _ManagerSiteAssignmentScreenState();
}

class _ManagerSiteAssignmentScreenState
    extends State<ManagerSiteAssignmentScreen> {
  Manager? selectedManager;
  final Set<String> selectedSiteIds = {};
  List<Site> sites = [];

  final managers = [
    Manager(id: 'M1', name: 'Surendar H', department: 'Operations'),
    Manager(id: 'M2', name: 'John Doe', department: 'Logistics'),
  ];

  void _fetchSitesForManager(Manager manager) {
    selectedSiteIds.clear();

    final fetchedSites = [
      Site(
        id: 'S1',
        name: 'Chennai HO',
        assignedToSelectedManager: manager.id == 'M1',
        assignedToOtherManager: manager.id != 'M1',
      ),
      Site(
        id: 'S2',
        name: 'Bangalore Site',
        assignedToSelectedManager: false,
        assignedToOtherManager: manager.id == 'M1',
      ),
      Site(
        id: 'S3',
        name: 'Coimbatore Plant',
        assignedToSelectedManager: false,
        assignedToOtherManager: false,
      ),
    ];

    for (final s in fetchedSites) {
      if (s.assignedToSelectedManager) {
        selectedSiteIds.add(s.id);
      }
    }

    setState(() {
      sites = fetchedSites;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          'Manager → Site Assignment',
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
          // MAIN CONTENT (HORIZONTAL SPLIT)
          // ===============================
          Expanded(
            child: Row(
              children: [
                // ===============================
                // LEFT → MANAGERS
                // ===============================
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.blue.shade50,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionHeader(
                          icon: Icons.supervisor_account,
                          title: 'Managers',
                          subtitle: 'Select a manager',
                          color: Colors.blue,
                        ),
                        const SizedBox(height: 12),

                        Expanded(
                          child: ListView.separated(
                            itemCount: managers.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final manager = managers[index];
                              final isSelected =
                                  selectedManager?.id == manager.id;

                              return InkWell(
                                borderRadius: BorderRadius.circular(12),
                                onTap: () {
                                  setState(() {
                                    selectedManager = manager;
                                    selectedSiteIds.clear();
                                    _fetchSitesForManager(manager);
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
                                    mainAxisSize: MainAxisSize.min,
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
                                          fontSize: 12,
                                          color: Colors.grey,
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

                // DIVIDER
                Container(width: 1, color: Colors.grey.shade300),

                // ===============================
                // RIGHT → SITES
                // ===============================
                Expanded(
                  flex: 6,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _sectionHeader(
                          icon: Icons.location_on,
                          title: 'Sites',
                          subtitle: selectedManager == null
                              ? 'Select a manager to view sites'
                              : 'Assign sites to ${selectedManager!.name}',
                          color: Colors.green,
                        ),
                        const SizedBox(height: 12),

                        Expanded(
                          child: selectedManager == null
                              ? const Center(child: Text('No manager selected'))
                              : GridView.builder(
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 1,
                                        crossAxisSpacing: 12,
                                        mainAxisSpacing: 12,
                                        childAspectRatio: 2.5,
                                      ),
                                  itemCount: sites.length,
                                  itemBuilder: (context, index) {
                                    final site = sites[index];
                                    final isSelected = selectedSiteIds.contains(
                                      site.id,
                                    );

                                    return InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: site.isLocked
                                          ? null
                                          : () {
                                              setState(() {
                                                isSelected
                                                    ? selectedSiteIds.remove(
                                                        site.id,
                                                      )
                                                    : selectedSiteIds.add(
                                                        site.id,
                                                      );
                                              });
                                            },
                                      child: Container(
                                        padding: const EdgeInsets.all(14),
                                        decoration: BoxDecoration(
                                          color: site.isLocked
                                              ? Colors.grey.shade200
                                              : isSelected
                                              ? Colors.green.shade50
                                              : Colors.white,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: site.isLocked
                                                ? Colors.grey
                                                : isSelected
                                                ? Colors.green
                                                : Colors.grey.shade300,
                                          ),
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Icon(
                                              site.isLocked
                                                  ? Icons.lock
                                                  : Icons.location_city,
                                              color: site.isLocked
                                                  ? Colors.grey
                                                  : Colors.green,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 10),

                                            // 🔐 Text area
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize
                                                    .min, // ⭐ CRITICAL
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    site.name,
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: const TextStyle(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 13,
                                                    ),
                                                  ),
                                                  if (site.isLocked)
                                                    const Text(
                                                      'Already Assigned',
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        color: Colors.red,
                                                      ),
                                                    ),
                                                ],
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
              ],
            ),
          ),

          // ===============================
          // SAVE BUTTON
          // ===============================
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: PrimaryActionButton(
                  onPressed: selectedManager == null
                      ? null
                      : () {
                          final payload = {
                            "managerId": selectedManager!.id,
                            "siteIds": selectedSiteIds.toList(),
                          };
                          debugPrint('Manager → Site Assignment: $payload');
                        },
                  label: 'Save Assignment',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // REUSABLE HEADER
  // ============================================================
  Widget _sectionHeader({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(title, style: AppTheme.headingStyle(context)),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: AppTheme.bodycontentStyle(
            context,
          ).copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}
