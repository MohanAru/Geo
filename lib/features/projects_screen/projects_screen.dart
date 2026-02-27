import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router.dart';

import '../../common/button.dart';

@RoutePage()
class ProjectsScreen extends StatefulHookConsumerWidget {
  const ProjectsScreen({super.key});

  @override
  ConsumerState<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends ConsumerState<ProjectsScreen> {
  String searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> leaveData = [
    {
      'project': 'MCQ',
      'client': 'Seyasoft',
      'pHead': 'Ravi',
      'pManager': 'Sathya',
      'purpose': 'Multiple Questions',
      'team': ['Francis', 'John', 'Maya'],
    },
    {
      'project': 'HRM',
      'client': 'Seyasoft',
      'pHead': 'Ravi',
      'pManager': 'Nazreen',
      'purpose': 'Human Resource',
      'team': ['Thomas', 'Priya', 'Maya'],
    },
  ];

  final Map<int, int?> selectedAvatarIndex = {};
  int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final filteredProjects = leaveData
        .where(
          (item) =>
              item['project'].toLowerCase().contains(
                searchQuery.toLowerCase(),
              ) ||
              item['client'].toLowerCase().contains(
                searchQuery.toLowerCase(),
              ) ||
              item['pHead'].toLowerCase().contains(searchQuery.toLowerCase()) ||
              item['pManager'].toLowerCase().contains(
                searchQuery.toLowerCase(),
              ) ||
              item['purpose'].toLowerCase().contains(searchQuery.toLowerCase()),
        )
        .toList();

    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "PROJECTS",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Projects View',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Palette.blackColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(
                  width: screenUtils.width(context) * 0.3,
                  height: screenUtils.height(context) * 0.05,
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: "Search",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Palette.blackColor),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpaceLarge(),

            Expanded(
              child: ListView.builder(
                itemCount: filteredProjects.length,
                itemBuilder: (context, index) {
                  final item = filteredProjects[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Palette.whiteColor,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 6,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// 🔹 Project & Client
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(
                              width: screenUtils.width(context) * 0.4,
                              child: Text(
                                '${item['project']}',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: Palette.blackColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ),
                            SizedBox(
                              width: screenUtils.width(context) * 0.4,
                              child: Text(
                                '${item['client']}',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: Palette.blackColor,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ),
                          ],
                        ),

                        UIHelper.verticalSpaceExtraSmall(),

                        /// 🔹 Project Head & Manager
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(
                              width: screenUtils.width(context) * 0.4,
                              child: Text(
                                '${item['pHead']}',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: Palette.blackColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ),
                            SizedBox(
                              width: screenUtils.width(context) * 0.4,
                              child: Text(
                                '${item['pManager']}',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: Palette.blackColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ),
                          ],
                        ),

                        UIHelper.verticalSpaceSmall(),

                        /// 🔹 Purpose & Team
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            SizedBox(
                              width: screenUtils.width(context) * 0.4,
                              child: Text(
                                '${item['purpose']}',
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: Palette.greenColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                    ),
                              ),
                            ),
                            SizedBox(
                              width: screenUtils.width(context) * 0.4,
                              child: Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: List.generate(
                                  (item['team'] as List<String>).length,
                                  (aIdx) {
                                    final name =
                                        (item['team'] as List<String>)[aIdx];
                                    final isSelected =
                                        selectedAvatarIndex[index] == aIdx;

                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              if (isSelected) {
                                                selectedAvatarIndex.remove(
                                                  index,
                                                );
                                              } else {
                                                selectedAvatarIndex[index] =
                                                    aIdx;
                                              }
                                            });
                                          },
                                          child: CircleAvatar(
                                            radius: 16,
                                            backgroundColor:
                                                Palette.lightYellowColor,
                                            child: Text(
                                              name.isNotEmpty
                                                  ? name[0].toUpperCase()
                                                  : '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color: Palette.blackColor,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                              // style: const TextStyle(
                                              //   color: Palette.blackColor,
                                              //   fontWeight: FontWeight.bold,
                                              // ),
                                            ),
                                          ),
                                        ),

                                        /// Drop-down container for selected avatar
                                        if (isSelected)
                                          Container(
                                            margin: const EdgeInsets.only(
                                              top: 6,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade100,
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black
                                                      .withOpacity(0.08),
                                                  blurRadius: 6,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                              border: Border.all(
                                                color: Colors.grey.shade300,
                                              ),
                                            ),
                                            child: Text(
                                              name,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                    color: Palette.blackColor,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 12,
                                                  ),
                                              // style: const TextStyle(
                                              //   fontSize: 12,
                                              //   fontWeight: FontWeight.w500,
                                              //   color: Colors.black87,
                                              // ),
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// class ProjectsScreen extends StatefulHookConsumerWidget {
//   const ProjectsScreen({super.key});
//
//   @override
//   ConsumerState<ProjectsScreen> createState() => _ProjectsScreenState();
// }
//
// class _ProjectsScreenState extends ConsumerState<ProjectsScreen> {
//   final List<Map<String, dynamic>> leaveData = [
//
//
//     {
//       'project': 'MCQ',
//       'client': 'Seyasoft',
//       'pHead': 'Ravi',
//       'pManager': 'Sathya',
//       'purpose': 'Multiple Questions',
//       'team': ['Francis', 'John', 'Maya'],
//     },
//     {
//       'project': 'HRM',
//       'client': 'Seyasoft',
//       'pHead': 'Ravi',
//       'pManager': 'Nazreen',
//       'purpose': 'Human Resource',
//       'team': ['Thomas', 'Priya', 'Maya'],
//     },
//   ];
//
//   final Map<int, int?> selectedAvatarIndex = {};
//   Color getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'approved':
//         return Colors.green;
//       case 'cancelled':
//         return Colors.red;
//       default:
//         return Colors.black;
//     }
//   }
//
//   int? selectedIndex;
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return BackgroundScaffold(
//       appBar: CustomAppBar(
//           backgroundColor: Palette.lightYellowColor,
//           leftIcon: Icons.arrow_back,
//           title: "Projects",
//           onLeftIconPressed: (){
//             Navigator.pop(context);
//           }
//
//       ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                      Text(
//                       'Projects View',
//                       style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         color: Palette.blackColor,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600
//                       ),
//                     ),
//                     // const SizedBox(height: 4),
//                     // Container(
//                     //   width: 100,
//                     //   height: 2,
//                     //   color: Palette.yellowColor1,
//                     // ),
//                   ],
//                 ),
//                 ElevatedButton.icon(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Palette.whiteColor,
//                     foregroundColor: Palette.blackColor,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                   ),
//                   onPressed: () {
//                   },
//                   label:  Text("Search",
//                     style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         color: Palette.blackColor,
//                         fontSize: 16,
//                     ),),
//                   //icon: const Icon(Icons.search_rounded, size: 18),
//
//                 ),
//               ],
//             ),
//             UIHelper.verticalSpaceLarge(),
//
//             Expanded(
//               child: ListView.builder(
//                 itemCount: leaveData.length,
//                 itemBuilder: (context, index) {
//                   final item = leaveData[index];
//                   return Container(
//                     margin: const EdgeInsets.only(bottom: 16),
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12),
//                       color: Palette.whiteColor,
//                       boxShadow: const [
//                         BoxShadow(
//                           color: Colors.black12,
//                           blurRadius: 6,
//                           offset: Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//
//                           children: [
//                             SizedBox(
//                               width: screenUtils.width(context)*0.4,
//
//                               child: Text(
//                                 '${item['project']} ',
//                                 style:
//                                 Theme.of(context).textTheme.bodyLarge?.copyWith(
//                                     color: Palette.blackColor,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w700
//                                 ),
//                               ),
//                             ),
//                             SizedBox(
//                               width: screenUtils.width(context)*0.4,
//                               child: Text(
//                                 '${item['client']} ',
//                                 style:
//                                 Theme.of(context).textTheme.bodyLarge?.copyWith(
//                                     color: Palette.blackColor,
//                                     fontSize: 16,
//                                     fontWeight: FontWeight.w700
//                                 ),
//
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         UIHelper.verticalSpaceExtraSmall(),
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//
//                           children: [
//                             SizedBox(
//                               width: screenUtils.width(context)*0.4,
//
//                               child: Text(
//                                 '${item['pHead']} ',
//                                 style:
//                                 Theme.of(context).textTheme.bodyLarge?.copyWith(
//                                     color: Palette.blackColor,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w400
//                                 ),
//                               ),
//                             ),
//                             SizedBox(
//                               width: screenUtils.width(context)*0.4,
//
//                               child: Text(
//                                 '${item['pManager']} ',
//                                 style:
//                                 Theme.of(context).textTheme.bodyLarge?.copyWith(
//                                     color: Palette.blackColor,
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w400
//                                 ),
//
//                               ),
//                             ),
//                           ],
//                         ),
//
//                         UIHelper.verticalSpaceSmall(),
//                         Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             SizedBox(
//                               width: screenUtils.width(context) * 0.4,
//                               child: Text(
//                                 '${item['purpose']}',
//                                 style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                                   color: Palette.greenColor,
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w400,
//                                 ),
//                               ),
//                             ),
//
//                             SizedBox(
//                               width: screenUtils.width(context) * 0.4,
//                               child: Wrap(
//                                 spacing: 6,
//                                 runSpacing: 6,
//                                 children: List.generate((item['team'] as List<String>).length, (aIdx) {
//                                   final name = (item['team'] as List<String>)[aIdx];
//                                   final isSelected = selectedAvatarIndex[index] == aIdx;
//
//                                   return Column(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       GestureDetector(
//                                         onTap: () {
//                                           setState(() {
//                                             if (isSelected) {
//                                               selectedAvatarIndex.remove(index);
//                                             } else {
//                                               selectedAvatarIndex[index] = aIdx;
//                                             }
//                                           });
//                                         },
//                                         child: CircleAvatar(
//                                           radius: 16,
//                                           backgroundColor: Palette.lightYellowColor,
//                                           child: Text(
//                                             name.isNotEmpty ? name[0].toUpperCase() : '',
//                                             style: const TextStyle(
//                                               color: Palette.blackColor,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//
//                                       // Drop container below selected avatar
//                                       if (isSelected)
//                                         Container(
//                                           margin: const EdgeInsets.only(top: 6),
//                                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//                                           decoration: BoxDecoration(
//                                             color: Colors.grey.shade100,
//                                             borderRadius: BorderRadius.circular(8),
//                                             boxShadow: [
//                                               BoxShadow(
//                                                 color: Colors.black.withOpacity(0.08),
//                                                 blurRadius: 6,
//                                                 offset: const Offset(0, 2),
//                                               ),
//                                             ],
//                                             border: Border.all(color: Colors.grey.shade300),
//                                           ),
//                                           child: Text(
//                                             name,
//                                             style: const TextStyle(
//                                               fontSize: 12,
//                                               fontWeight: FontWeight.w500,
//                                               color: Colors.black87,
//                                             ),
//                                           ),
//                                         ),
//                                     ],
//                                   );
//                                 }),
//                               ),
//                             )
//                           ],
//                         )
//
//                       ],
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }







