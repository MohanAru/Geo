import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/custom_dropown_widget.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/common/services/text_form_field.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:flutter/painting.dart' as painting;

@RoutePage()
class TimeSheetFilterScreen extends StatefulHookConsumerWidget {
  const TimeSheetFilterScreen({super.key});

  @override
  ConsumerState<TimeSheetFilterScreen> createState() =>
      _TimeSheetFilterScreenState();
}

class _TimeSheetFilterScreenState extends ConsumerState<TimeSheetFilterScreen> {
  final List<String> projectTypes = ["HRM", "MCQ", "FMSCII"];
  final timeSheetNameController = TextEditingController();
  final taskDescriptionController = TextEditingController();

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  DateTime selectedMonth = DateTime.now();

  @override
  Widget build(BuildContext context) {
    final selectedLeaveType = useState<String?>(null);
    String selectedValue = 'Month';
    final List<String> items = ['Day', 'Week', 'Month', 'Year'];
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "TIME LOGS",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Add Time Sheet",
                  // "Selected Date: ${selectedDay.day}/${selectedDay.month}/${selectedDay.year}",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Palette.activeHeadingBlack1,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                UIHelper.verticalSpaceMedium(),
                SingleChildScrollView(
                  child: Column(
                    children: [
                      UIHelper.verticalSpaceMedium(),
                      HrmTextFormfield(
                        controller: timeSheetNameController,
                        labelText: "Select Project",
                        textFormfieldBorderRadius: 10,
                        titleName: "Time Sheet Name",
                      ),
                      UIHelper.verticalSpaceMedium(),
                      CustomDropdown<String>(
                        label: "Filter By Project",
                        hint: "Select a Project",
                        items: projectTypes,
                        value: selectedLeaveType.value,
                        onChanged: (val) => selectedLeaveType.value = val,
                      ),
                      UIHelper.verticalSpaceMedium(),

                      HrmTextFormfield(
                        textFormfieldBorderRadius: 10,
                        controller: taskDescriptionController,
                        labelText: "Enter Task Description",
                        titleName: "Task Description",
                        maxLines: 5,
                      ),
                    ],
                  ),
                ),
                UIHelper.verticalSpaceMedium(),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // Dropdown with border
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedValue,
                          dropdownColor: Colors.white,

                          icon: const Icon(
                            Icons.keyboard_arrow_down,
                            color: Palette.activeHeadingBlack1,
                          ),
                          items: items.map((String item) {
                            return DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              setState(() {
                                selectedValue = value;
                              });
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    // Delete icon
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          // Your delete logic
                        },
                      ),
                    ),
                  ],
                ),
                UIHelper.verticalSpaceMedium(),

                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade400),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    children: [
                      // Table Header
                      Container(
                        color: Colors.amber.shade50,
                        child: Row(
                          children: [
                            _buildTableHeader(
                              'TimeSheet Name',
                              screenUtils.width(context) * 0.27,
                            ),
                            _buildTableHeader(
                              'TimeSheet Description',
                              screenUtils.width(context) * 0.28,
                            ),
                            _buildTableHeader(
                              'TimeSheet Date',
                              screenUtils.width(context) * 0.29,
                            ),
                          ],
                        ),
                      ),

                      // No Records Row
                      Container(
                        padding: const EdgeInsets.all(12),
                        alignment: Alignment.center,
                        child: const Text(
                          'No Records Found',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),

                UIHelper.verticalSpaceMedium(),
                Center(
                  child: ExpandedElevatedButtonNew(
                    btnWidth: screenUtils.width(context) * 0.6,
                    btnHeight: screenUtils.height(context) * 0.06,
                    borderRadius: 10,
                    btnName: 'Send For Approval',
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Palette.blackColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    onPressed: () {
                      showCustomToast(
                        context: context,
                        message: 'Added Successfully',
                        type: ToastType.success,
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
                UIHelper.verticalSpaceMedium(),

                Center(
                  child: ExpandedElevatedButtonNew(
                    btnWidth: screenUtils.width(context) * 0.6,
                    btnHeight: screenUtils.height(context) * 0.06,
                    backgroundColors: Palette.whiteColor,
                    borderSide: const BorderSide(
                      color: Palette.yellowColor,
                      width: 2,
                    ),
                    textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Palette.blackColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    borderRadius: 10,
                    btnName: 'Close',
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTableHeader(String title, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Palette.blackColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              //   style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
          const Icon(Icons.arrow_drop_up, size: 16),
        ],
      ),
    );
  }
}
