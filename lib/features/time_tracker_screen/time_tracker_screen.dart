import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:geolocationpro/routes/app_router.dart';
import 'package:geolocationpro/routes/router.dart';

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
class TimeTrackerScreen extends StatefulHookConsumerWidget {
  const TimeTrackerScreen({super.key});

  @override
  ConsumerState<TimeTrackerScreen> createState() => _TimeTrackerScreenState();
}

class _TimeTrackerScreenState extends ConsumerState<TimeTrackerScreen> {
  int selectedTabIndex = 0;

  final List<String> projectTypes = ["HRM", "MCQ", "FMSCII"];

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  void _onPreviousMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1);
    });
  }

  void _onNextMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1);
    });
  }

  DateTime selectedMonth = DateTime.now();

  void _previousMonth() {
    setState(() {
      selectedMonth = DateTime(selectedMonth.year, selectedMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      selectedMonth = DateTime(selectedMonth.year, selectedMonth.month + 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "TIME LOGS",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Column(
        children: [
          // Top Tab Buttons
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    buildTabButton("Time logs", 0),
                    const SizedBox(width: 10),
                    buildTabButton("Time sheet", 1),
                  ],
                ),

                Row(
                  children: [
                    if (selectedTabIndex == 1)
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: IconButton(
                          icon: Icon(
                            Icons.add_circle_outline_rounded,
                            color: Colors.black,
                          ),
                          onPressed: () {
                            // context.router.pushNamed(
                            //   RouterPath.timeSheetFilterScreen,
                            // );
                            context.router.push(TimeSheetFilterRoute());
                          },
                        ),
                      ),
                    //    SizedBox(width: 8),
                    if (selectedTabIndex == 0)
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: IconButton(
                          icon: Icon(Icons.download, color: Colors.black),
                          onPressed: () {},
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),

          selectedTabIndex == 0
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 08,
                    horizontal: 24,
                  ),
                  child: Card(
                    elevation: 4,
                    child: Container(
                      padding: EdgeInsets.all(08),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "${_getMonthName(_focusedDay.month)} ${_focusedDay.year}",
                                style: Theme.of(context).textTheme.bodyLarge
                                    ?.copyWith(
                                      color: Color(0xFF222F3E),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18,
                                    ),
                                // style: const TextStyle(
                                //   fontSize: 18,
                                //   fontWeight: FontWeight.w600,
                                // ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.arrow_back_ios,
                                      size: 16,
                                      color: Palette.blackColor,
                                    ),
                                    onPressed: _onPreviousMonth,
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.arrow_forward_ios,
                                      size: 16,
                                      color: Palette.blackColor,
                                    ),
                                    onPressed: _onNextMonth,
                                  ),
                                ],
                              ),
                            ],
                          ),

                          TableCalendar(
                            sixWeekMonthsEnforced: false,
                            shouldFillViewport: false,
                            firstDay: DateTime.utc(2020, 1, 1),
                            lastDay: DateTime.utc(2030, 12, 31),
                            focusedDay: _focusedDay,
                            calendarFormat: CalendarFormat.month,
                            headerVisible: false, // hide default header
                            calendarStyle: const CalendarStyle(
                              todayDecoration: BoxDecoration(
                                color: Colors.amber,
                                shape: BoxShape.circle,
                              ),
                              selectedDecoration: BoxDecoration(
                                color: Colors.blueAccent,
                                shape: BoxShape.circle,
                              ),
                            ),
                            selectedDayPredicate: (day) {
                              return isSameDay(_selectedDay, day);
                            },
                            onDaySelected: (selectedDay, focusedDay) {
                              setState(() {
                                _selectedDay = selectedDay;
                                _focusedDay = focusedDay;
                              });
                              _showDateFormDialog(selectedDay);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      UIHelper.verticalSpaceLarge(),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        width: screenUtils.width(context) * 0.6,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              DateFormat(
                                'MMMM yyyy',
                              ).format(selectedMonth).toUpperCase(),

                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(
                                    color: Palette.blackColor,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                              // style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),

                            IconButton(
                              icon: const Icon(
                                Icons.chevron_left,
                                color: Palette.activeHeadingBlack1,
                              ),
                              onPressed: _previousMonth,
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.chevron_right,
                                color: Palette.activeHeadingBlack1,
                              ),
                              onPressed: _nextMonth,
                            ),
                          ],
                        ),
                      ),
                      UIHelper.verticalSpaceLarge(),

                      // Table
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey.shade400),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: SingleChildScrollView(
                          scrollDirection:
                              Axis.horizontal, // Horizontal scrolling
                          child: SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: Column(
                              children: [
                                // Table Header
                                Container(
                                  color: Colors.amber.shade50,
                                  child: Row(
                                    children: [
                                      _buildTableHeader(
                                        'TimeSheet Name',
                                        screenUtils.width(context) * 0.3,
                                      ),
                                      _buildTableHeader(
                                        'TimeSheet Description',
                                        screenUtils.width(context) * 0.32,
                                      ),
                                      _buildTableHeader(
                                        'TimeSheet Date',
                                        screenUtils.width(context) * 0.3,
                                      ),
                                    ],
                                  ),
                                ),

                                // No Records Row
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'No Records Found',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Palette.greyColor,
                                          fontSize: 14,
                                          // style: TextStyle(color: Colors.grey,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
        ],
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
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Palette.blackColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              // style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
          const Icon(Icons.arrow_drop_up, size: 16),
        ],
      ),
    );
  }

  Widget buildTabButton(String title, int index) {
    final isSelected = selectedTabIndex == index;

    // Measure the text width
    final textPainter = TextPainter(
      text: TextSpan(
        text: title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Palette.blackColor,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      maxLines: 1,
      textDirection: painting.TextDirection.ltr,

      //  textDirection: TextDirection.ltr,
    )..layout();

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTabIndex = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isSelected ? Palette.blackColor : Palette.greyColor,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
            // TextStyle(
            //   fontWeight: FontWeight.w500,
            //   color: isSelected ? Colors.black : Colors.grey,
            // ),
          ),
          if (isSelected) const SizedBox(height: 4),
          if (isSelected)
            Container(
              height: 3,
              width: textPainter.width, // exact text width
              color: Palette.yellowColor,
            ),
        ],
      ),
    );
  }

  String _getMonthName(int month) {
    const months = [
      "January",
      "February",
      "March",
      "April",
      "May",
      "June",
      "July",
      "August",
      "September",
      "October",
      "November",
      "December",
    ];
    return months[month - 1];
  }

  void _showDateFormDialog(DateTime selectedDay) {
    final emailController = TextEditingController();
    final nameController = TextEditingController();
    final remarksController = TextEditingController();
    String? selectedLeaveType;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: (context, animation1, animation2) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 24, horizontal: 12),
          child: Center(
            child: Card(
              elevation: 4,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Palette.lightGreyColor,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.75,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Add Time Logs",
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

                          CustomDropdown<String>(
                            label: "Project Name",
                            hint: "Select Project",
                            items: projectTypes,
                            value: selectedLeaveType,
                            onChanged: (val) {
                              setState(() => selectedLeaveType = val);
                            },
                          ),
                          UIHelper.verticalSpaceMedium(),

                          HrmTextFormfield(
                            controller: nameController,
                            labelText: "Enter Task Name",
                            textFormfieldBorderRadius: 10,
                            titleName: "Task Name",
                          ),
                          UIHelper.verticalSpaceMedium(),

                          HrmTextFormfield(
                            textFormfieldBorderRadius: 10,
                            controller: remarksController,
                            labelText: "Enter Task Description",
                            titleName: "Task Description",
                            maxLines: 5,
                          ),
                        ],
                      ),
                    ),
                    Spacer(),

                    Center(
                      child: ExpandedElevatedButtonNew(
                        btnWidth: screenUtils.width(context) * 0.5,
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
                    ),
                    UIHelper.verticalSpaceSmall(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildLeaveCard({
    required String type,
    required String days,
    required String date,
    required String status,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "$type  -  $days",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Palette.blackColor,
                fontWeight: FontWeight.bold,
              ),
            ),
            UIHelper.verticalSpaceExtraSmall(),
            Text(
              date,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Palette.blackColor),
            ),
            UIHelper.verticalSpaceExtraSmall(),

            Text(
              status,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Palette.greenColor),
            ),
          ],
        ),
      ),
    );
  }
}
