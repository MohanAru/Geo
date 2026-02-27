import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:geolocationpro/common/harcodedValues/homeScreenHardDatas.dart';
import 'package:geolocationpro/features/ActivityPhaseScreens/models/worker_model.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/deliveryPersonModel.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/siteEngineersModels.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/techinicanModelClass.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/userRole.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/workersScreen/workersHomeMainScree.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/admin_Homescreen/adminMainScreen.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ManagaerScreens/managerMainScreen.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

final selectedUserRoleProvider = StateProvider<UserRole>((ref) {
  return UserRole.admin; // default role
});

final siteEngineerHomeProvider = FutureProvider<SiteEngineerHomeModel>((
  ref,
) async {
  return SiteEngineerHomeModel.fromJson(HardCodedValues.admin);
});

final workerHomeProvider = FutureProvider<DeliveryPersonHomeModel>((ref) async {
  return DeliveryPersonHomeModel.fromJson(HardCodedValues.worker);
});
final managerProvider = FutureProvider<Technician>((ref) async {
  return Technician.fromJson(HardCodedValues.manager);
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});
  String homeTitleByRole(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return 'Admin Dashboard';

      case UserRole.manager:
        return 'Manager Dashboard';

      case UserRole.worker:
        return 'My Work Dashboard';

      default:
        return 'Dashboard';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    /// 🔑 Role chosen anonymously via popup menu
    final role = ref.watch(selectedUserRoleProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: Text(
          homeTitleByRole(role),
          style: AppTheme.bodyTitle(
            context,
          ).copyWith(fontWeight: FontWeight.w700, color: Colors.grey.shade900),
        ),

        actions: [_roleSwitcher(ref)],
      ),
      body: _buildByRole(role, ref),
    );
  }

  /// 🔁 ROLE SWITCH MENU
  Widget _roleSwitcher(WidgetRef ref) {
    final selectedRole = ref.watch(selectedUserRoleProvider);

    return PopupMenuButton<UserRole>(
      icon: const Icon(Icons.switch_account),
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      clipBehavior: Clip.hardEdge,
      surfaceTintColor: Colors.white,
      color: Colors.white,
      menuPadding: const EdgeInsets.all(8),
      tooltip: "Switch Role",
      onSelected: (role) {
        ref.read(selectedUserRoleProvider.notifier).state = role;
      },
      itemBuilder: (context) => [
        _roleItem(context, selectedRole, UserRole.admin, "Admin"),
        _roleItem(context, selectedRole, UserRole.manager, "Manager"),
        _roleItem(context, selectedRole, UserRole.worker, "Workers"),
      ],
    );
  }

  PopupMenuItem<UserRole> _roleItem(
    BuildContext context,
    UserRole selectedRole,
    UserRole role,
    String label,
  ) {
    final isSelected = selectedRole == role;

    return PopupMenuItem<UserRole>(
      value: role,
      child: Row(
        children: [
          /// ✔ Selection Indicator
          if (isSelected)
            const Icon(Icons.check_circle, size: 18, color: Colors.green)
          else
            const SizedBox(width: 18),

          const SizedBox(width: 8),

          /// Role Text
          Expanded(
            child: Text(
              label,
              style: AppTheme.bodycontentStyle(context).copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🧭 ROLE ROUTER
  Widget _buildByRole(UserRole role, WidgetRef ref) {
    switch (role) {
      case UserRole.admin:
        return ref
            .watch(siteEngineerHomeProvider)
            .when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => _error(e),
              data: (data) => AdminHomeScreen(data: data),
            );

      case UserRole.manager:
        return ref
            .watch(managerProvider)
            .when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => _error(e),
              data: (data) => ManagerMainHomeScreen(data: data),
            );
      case UserRole.worker:
        return ref
            .watch(workerHomeProvider)
            .when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => _error(e),
              data: (data) => WorkersMainHomeScreen(data: data),
            );
      default:
        return _unknownRole();
    }
  }

  Widget _error(Object e) {
    return Center(
      child: Text("Error: $e", style: const TextStyle(color: Colors.red)),
    );
  }

  Widget _unknownRole() {
    return const Center(
      child: Text("Unsupported role", style: TextStyle(fontSize: 16)),
    );
  }
}
