import 'package:flutter/material.dart';
import 'package:flutter_floating_bottom_bar/flutter_floating_bottom_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CustomBottomNavigationScreen extends ConsumerWidget {
//   const CustomBottomNavigationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currentIndex = ref.watch(homeProvider);
//     final notifier = ref.read(homeProvider.notifier);
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
//       padding: const EdgeInsets.symmetric(vertical: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(32),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: List.generate(5, (index) {
//           IconData icon;
//           String label;
//
//           switch (index) {
//             case 0:
//               icon = Icons.home;
//               label = 'HOME';
//               break;
//             case 1:
//               icon = Icons.grid_view;
//               label = '';
//               break;
//             case 2:
//               icon = Icons.add_circle_outline;
//               label = '';
//               break;
//             case 3:
//               icon = Icons.refresh;
//               label = '';
//               break;
//             case 4:
//             default:
//               icon = Icons.more_horiz;
//               label = '';
//           }
//
//           final isSelected = index == currentIndex;
//
//           return GestureDetector(
//             onTap: () {
//               notifier.state = index;
//             },
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Icon(
//                   icon,
//                   color: isSelected ? Colors.orange : Colors.black54,
//                 ),
//                 if (label.isNotEmpty)
//                   Text(
//                     label,
//                     style: TextStyle(
//                       fontWeight: FontWeight.bold,
//                       fontSize: 12,
//                       color: isSelected ? Colors.orange : Colors.black54,
//                     ),
//                   ),
//               ],
//             ),
//           );
//         }),
//       ),
//     );
//   }
// }

import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class CustomBottomNavbar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;

  const CustomBottomNavbar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(Icons.home_rounded, "Home"),
      _NavItem(Icons.grid_view_rounded, "Services"),
      _NavItem(Icons.assignment_turned_in_rounded, "Approval"),
      _NavItem(Icons.person_rounded, "Profile"),
    ];

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.08,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.15),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = index == selectedIndex;

              return GestureDetector(
                onTap: () => onTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.03,
                    vertical: MediaQuery.of(context).size.height * 0.01,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Palette.primary.withOpacity(.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[index].icon,
                        size: MediaQuery.of(context).size.height * 0.02,
                        color: isSelected
                            ? Palette.primary
                            : Colors.grey.shade600,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        items[index].label,
                        style: AppTheme.bodycontentStyle(context).copyWith(
                          fontSize: 10.sp,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.w500,
                          color: isSelected
                              ? Palette.primary
                              : Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  _NavItem(this.icon, this.label);
}
