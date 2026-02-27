import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

class WeeklyAttendanceScreen extends StatelessWidget {
  const WeeklyAttendanceScreen({super.key});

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
      {
        "date": "27",
        "day": "Wed",
        "status": "Absent",
        "in": "-",
        "out": "-",
        "hours": "-",
      },
      {
        "date": "26",
        "day": "Tue",
        "status": "Present",
        "in": "10:15am",
        "out": "7:18pm",
        "hours": "9:03",
      },
      // Add more rows here...
    ];

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: DataTable(
            headingRowColor: MaterialStateProperty.all(const Color(0xFFF4F4F4)),
            columnSpacing: 16,
            columns: [
              DataColumn(
                label: Text(
                  "Date",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.blackColor,
                    fontSize: 14,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  "Day",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.blackColor,
                    fontSize: 14,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  "Status",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.blackColor,
                    fontSize: 14,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  "In",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.blackColor,
                    fontSize: 14,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  "Out",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.blackColor,
                    fontSize: 14,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  "Hours",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Palette.blackColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
            rows: attendanceData.map((row) {
              final isToday = row["date"] == "28";
              return DataRow(
                color: isToday
                    ? MaterialStateProperty.all(const Color(0xFFFFF2CC))
                    : null,
                cells: [
                  DataCell(
                    Text(
                      row["date"]!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      row["day"]!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      row["status"]!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      row["in"]!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      row["out"]!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      row["hours"]!,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
