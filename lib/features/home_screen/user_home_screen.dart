import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/ModelClasses/userRole.dart';
import 'package:geolocationpro/features/Dashboard/indexes/HomeScreen/homeMainScreen.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/custom_bottom_bar.dart';
import 'package:geolocationpro/features/aproval_screen/approval_screen.dart';
import 'package:geolocationpro/features/home_screen/components/home_provider.dart';
import 'package:geolocationpro/features/home_screen/user_home_screen_body.dart';
import 'package:geolocationpro/features/more_screen/more_screen.dart';
import 'package:geolocationpro/features/services_screen/service_body.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

// import '../ActivityPhaseScreens/models/user_role.dart';

@RoutePage()
class UserHomeScreen extends StatefulHookConsumerWidget {
  const UserHomeScreen({super.key});

  @override
  UserHomeScreenState createState() => UserHomeScreenState();
}

class UserHomeScreenState extends ConsumerState<UserHomeScreen> {
  final PageStorageBucket bucket = PageStorageBucket();

  late List<Widget> screens;
  @override
  void initState() {
    super.initState();
    screens = [
      // HomeScreen(),
      UserHomeScreenBody(),
      ServiceBodyScreen(),
      ApprovalScreen(),
      MoreScreen(),
    ];
  }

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
  Widget build(BuildContext context) {
    final currentIndex = ref.watch(homeProvider);
    final role = ref.watch(selectedUserRoleProvider);
    return RefreshIndicator(
      backgroundColor: Palette.whiteColor,
      color: Palette.blackColor,
      onRefresh: () async {},
      child: BackgroundScaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0,
          title: Text(
            homeTitleByRole(role),
            style: AppTheme.bodyTitle(context).copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.grey.shade900,
            ),
          ),

          actions: [_roleSwitcher(ref)],
        ),
        bottomNavigationBar: CustomBottomNavbar(
          selectedIndex: currentIndex,
          onTap: (index) {
            ref.read(homeProvider.notifier).state = index;
          },
        ),
        child: PageStorage(bucket: bucket, child: screens[currentIndex]),

        //   bottomNavigationBar: CustomBottomNavigationScreen(),
      ),
    );
  }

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
}
