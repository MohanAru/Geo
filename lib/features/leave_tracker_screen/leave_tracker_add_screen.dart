import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/custom_dropown_widget.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

@RoutePage()
class LeaveTrackerAddScreen extends StatefulHookConsumerWidget {
  const LeaveTrackerAddScreen({super.key});

  @override
  ConsumerState<LeaveTrackerAddScreen> createState() =>
      _LeaveTrackerAddScreenState();
}

class _LeaveTrackerAddScreenState extends ConsumerState<LeaveTrackerAddScreen> {
  final List<String> leaveTypes = [
    "Sick Leave",
    "Casual Leave",
    "Earned Leave",
  ];
  final List<String> substituteEmployees = ["Alice", "Bob", "Charlie"];

  @override
  Widget build(BuildContext context) {
    final selectedLeaveType = useState<String?>(null);
    final selectedSubstitute = useState<String?>(null);
    final fromDate = useState<DateTime?>(null);
    final toDate = useState<DateTime?>(null);
    final selectedShift = useState<String>('Full day');

    Future<void> pickDate(
      BuildContext context,
      ValueNotifier<DateTime?> dateHolder,
    ) async {
      final picked = await showDatePicker(
        context: context,
        initialDate: dateHolder.value ?? DateTime.now(),
        firstDate: DateTime(2020),
        lastDate: DateTime(2100),
      );
      if (picked != null) dateHolder.value = picked;
    }

    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "LEAVE TRACKER",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Leave Request',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Palette.activeHeadingBlack3,
                ),
              ),
            ),
            UIHelper.verticalSpaceLarge(),
            CustomDropdown<String>(
              label: "Leave Type",
              hint: "Select leave type",
              items: leaveTypes,
              value: selectedLeaveType.value,
              onChanged: (val) => selectedLeaveType.value = val,
            ),
            UIHelper.verticalSpaceLarge(),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => pickDate(context, fromDate),
                    child: AbsorbPointer(
                      child: Material(
                        elevation: 4, // Adjust elevation as needed
                        shadowColor: Colors.grey.withOpacity(
                          0.3,
                        ), // Optional shadow color
                        borderRadius: BorderRadius.circular(8),
                        child: TextFormField(
                          decoration: InputDecoration(
                            fillColor: Palette.whiteColor,
                            filled: true,
                            hintText: "From date",
                            hintStyle: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: Palette.greyColor),
                            suffixIcon: const Icon(
                              Icons.calendar_today,
                              color: Palette.greyColor,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Palette.whiteColor,
                              ), // Normal border color
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.blue,
                                width: 2,
                              ), // Focus border color
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          controller: TextEditingController(
                            text: fromDate.value != null
                                ? "${fromDate.value!.day}/${fromDate.value!.month}/${fromDate.value!.year}"
                                : "",
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () => pickDate(context, toDate),
                    child: AbsorbPointer(
                      child: Material(
                        elevation: 4, // Adjust elevation as needed
                        shadowColor: Colors.grey.withOpacity(
                          0.3,
                        ), // Optional shadow color
                        borderRadius: BorderRadius.circular(8),
                        child: TextFormField(
                          decoration: InputDecoration(
                            fillColor: Palette.whiteColor,
                            filled: true,
                            hintText: "To date",
                            hintStyle: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: Palette.greyColor),
                            suffixIcon: const Icon(
                              Icons.calendar_today,
                              color: Palette.greyColor,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 14,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Palette.whiteColor,
                              ), // Normal border color
                              borderRadius: BorderRadius.circular(8),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.blue,
                                width: 2,
                              ), // Focus border color
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          controller: TextEditingController(
                            text: toDate.value != null
                                ? "${toDate.value!.day}/${toDate.value!.month}/${toDate.value!.year}"
                                : "",
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            UIHelper.verticalSpaceLarge(),

            ToggleButtons(
              isSelected: [
                selectedShift.value == "Full day",
                selectedShift.value == "AN",
                selectedShift.value == "FN",
              ],
              onPressed: (index) {
                final options = ["Full day", "AN", "FN"];
                selectedShift.value = options[index];
              },
              borderRadius: BorderRadius.circular(40),
              selectedColor: Palette.activeRed,
              fillColor: Palette.activeLightRed,
              borderColor: Palette.borderColor,
              selectedBorderColor: Palette.activeRed,

              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: screenUtils.width(context) * 0.2,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Full day"),
                        if (selectedShift.value == "Full day") ...[
                          UIHelper.horizontalSpaceExtraSmall(),

                          const Icon(Icons.check, size: 16),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: screenUtils.width(context) * 0.2,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("AN"),
                        if (selectedShift.value == "AN") ...[
                          UIHelper.horizontalSpaceExtraSmall(),

                          const Icon(Icons.check, size: 16),
                        ],
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: screenUtils.width(context) * 0.2,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("FN"),
                        if (selectedShift.value == "FN") ...[
                          UIHelper.horizontalSpaceExtraSmall(),
                          const Icon(Icons.check, size: 16),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),

            UIHelper.verticalSpaceLarge(),

            CustomDropdown<String>(
              label: "Substitute Employee",
              hint: "Substitute Employee",
              items: substituteEmployees,
              value: selectedSubstitute.value,
              onChanged: (val) => selectedSubstitute.value = val,
            ),

            const Spacer(),
            ExpandedElevatedButtonNew(
              btnHeight: screenUtils.height(context) * 0.06,
              borderRadius: 10,
              btnName: 'Submit',
              onPressed: () {
                showCustomToast(
                  context: context,
                  message: 'Added Successfully',
                  type: ToastType.success,
                );
                Navigator.pop(context);
              },
            ),
            UIHelper.verticalSpaceMedium(),
          ],
        ),
      ),
    );
  }
}
