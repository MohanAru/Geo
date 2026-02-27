import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
import 'package:table_calendar/table_calendar.dart';

class MonthlyAttendanceScreen extends StatefulWidget {
  const MonthlyAttendanceScreen({super.key});

  @override
  State<MonthlyAttendanceScreen> createState() =>
      _MonthlyAttendanceScreenState();
}

class _MonthlyAttendanceScreenState extends State<MonthlyAttendanceScreen> {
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

  @override
  Widget build(BuildContext context) {
    final attendanceData = [
      {
        "date": "28",
        "day": "Thu",
        "status": "Present",
        "in": "10:14am",
        "out": "-",
        "hours": "-",
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      child: Column(
        children: [
          Card(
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
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Palette.blackColor,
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
                  //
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
                    },
                  ),
                ],
              ),
            ),
          ),

          UIHelper.verticalSpaceLarge(),
          Card(
            elevation: 4,
            color: Palette.whiteColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12), // Rounded corners
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(
                      const Color(0xFFFFF2CC),
                    ),
                    columnSpacing: 16,
                    columns: [
                      DataColumn(
                        label: Text(
                          "Date",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Day",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Status",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "In",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Out",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                      DataColumn(
                        label: Text(
                          "Hours",
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Palette.blackColor,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ],
                    rows: attendanceData.map((row) {
                      final isToday = row["date"] == "28";
                      return DataRow(
                        color: isToday
                            ? MaterialStateProperty.all(const Color(0xFFFFFFFF))
                            : null,
                        cells: [
                          DataCell(
                            Text(
                              row["date"]!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Palette.blackColor),
                            ),
                          ),
                          DataCell(
                            Text(
                              row["day"]!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Palette.blackColor),
                            ),
                          ),
                          DataCell(
                            Text(
                              row["status"]!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Palette.blackColor),
                            ),
                          ),
                          DataCell(
                            Text(
                              row["in"]!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Palette.blackColor),
                            ),
                          ),
                          DataCell(
                            Text(
                              row["out"]!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Palette.blackColor),
                            ),
                          ),
                          DataCell(
                            Text(
                              row["hours"]!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: Palette.blackColor),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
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
}
