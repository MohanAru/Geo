import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/manager_provider.dart';
import 'assign_sites_screen.dart';

class ManagersScreen extends ConsumerWidget {
  const ManagersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final managers = ref.watch(managerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("Managers")),
      body: ListView(
        children: managers.map((m) {
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(m.name),
              subtitle: Text(m.email),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.map),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AssignSitesScreen(manager: m),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => ref
                        .read(managerProvider.notifier)
                        .deleteManager(m.id),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
