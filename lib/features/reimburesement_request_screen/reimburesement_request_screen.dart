import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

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
class ReimburesementRequestScreen extends StatefulHookConsumerWidget {
  const ReimburesementRequestScreen({super.key});

  @override
  ConsumerState<ReimburesementRequestScreen> createState() =>
      _ReimburesementRequestScreenState();
}

class _ReimburesementRequestScreenState
    extends ConsumerState<ReimburesementRequestScreen> {
  int selectedTabIndex = 0;

  final List<String> projectTypes = ["HRM", "MCQ", "FMSCII"];

  DateTime _focusedDay = DateTime.now();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "REIMBURSEMENT REQUEST",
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
                    buildTabButton("Reimbursement Summary", 0),
                    const SizedBox(width: 10),
                    buildTabButton("Add", 1),
                  ],
                ),
              ],
            ),
          ),

          selectedTabIndex == 0
              ? Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12.0,
                    horizontal: 24,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal, // Horizontal scrolling
                    child: SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        children: [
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
                                        'Date of Request',
                                        screenUtils.width(context) * 0.3,
                                      ),
                                      _buildTableHeader(
                                        'Amount',
                                        screenUtils.width(context) * 0.25,
                                      ),
                                      _buildTableHeader(
                                        'Reason',
                                        screenUtils.width(context) * 0.3,
                                      ),
                                    ],
                                  ),
                                ),

                                Row(
                                  children: [
                                    _buildTableCell(
                                      "18-02-2025",
                                      screenUtils.width(context) * 0.3,
                                    ),
                                    _buildTableCell(
                                      "100",
                                      screenUtils.width(context) * 0.25,
                                    ),
                                    _buildTableCell(
                                      "Client Office",
                                      screenUtils.width(context) * 0.3,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    _buildTableCell(
                                      "15-02-2025",
                                      screenUtils.width(context) * 0.3,
                                    ),
                                    _buildTableCell(
                                      "200",
                                      screenUtils.width(context) * 0.25,
                                    ),
                                    _buildTableCell(
                                      "Petrol Expenses",
                                      screenUtils.width(context) * 0.3,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    _buildTableCell(
                                      "13-02-2025",
                                      screenUtils.width(context) * 0.3,
                                    ),
                                    _buildTableCell(
                                      "1000",
                                      screenUtils.width(context) * 0.25,
                                    ),
                                    _buildTableCell(
                                      "Office Requirements",
                                      screenUtils.width(context) * 0.3,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12.0,
                    horizontal: 24,
                  ),
                  child: Column(
                    children: [
                      HrmTextFormfield(
                        textFormfieldBorderRadius: 10,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        titleName: "Amount",
                        controller: amountController,
                        labelText: 'Enter amount',
                        maxLines: 1,

                        //  validation: (value) => validatePassword(value),
                      ),
                      UIHelper.verticalSpaceMedium(),
                      HrmTextFormfield(
                        textFormfieldBorderRadius: 10,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        titleName: "Reason",
                        controller: reasonController,
                        labelText: 'Enter reason',
                        maxLines: 1,

                        //  validation: (value) => validatePassword(value),
                      ),
                      UIHelper.verticalSpaceMedium(),
                    ],
                  ),
                ),

          if (selectedTabIndex == 1)
            ExpandedElevatedButtonNew(
              btnHeight: screenUtils.height(context) * 0.05,
              btnWidth: screenUtils.width(context) * 0.4,
              borderRadius: 10,
              btnName: 'Submit',
              textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Palette.whiteColor,
                //  fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
              onPressed: () {
                showCustomToast(
                  context: context,
                  message: 'Submitted Successfully',
                  type: ToastType.success,
                );
                Navigator.pop(context);
              },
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
                fontWeight: FontWeight.w600,
                fontSize: 14,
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
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
          // fontSize: 12,
        ),
        // style: const TextStyle(fontWeight: FontWeight.w500),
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
              color: isSelected ? Colors.black : Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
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

  Widget _buildTableCell(String text, double width) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Palette.blackColor,
          fontSize: 14,
        ),
      ),
    );
  }
}
