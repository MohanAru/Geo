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

@RoutePage()
class AddSalaryAdvanceScreen extends StatefulHookConsumerWidget {
  const AddSalaryAdvanceScreen({super.key});

  @override
  ConsumerState<AddSalaryAdvanceScreen> createState() =>
      _AddSalaryAdvanceScreenState();
}

class _AddSalaryAdvanceScreenState
    extends ConsumerState<AddSalaryAdvanceScreen> {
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

    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final TextEditingController startDateController = TextEditingController();
    final TextEditingController endDateController = TextEditingController();
    final TextEditingController amountController = TextEditingController();
    final TextEditingController tenureController = TextEditingController();

    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "SALARY ADVANCE",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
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
            UIHelper.verticalSpaceLarge(),
            HrmTextFormfield(
              textFormfieldBorderRadius: 10,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              titleName: "Advance Start Month",
              controller: startDateController,
              labelText: 'dd-mm-yyyy',
              readOnly: true,
              onTap: () async {
                final DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );

                if (pickedDate != null) {
                  startDateController.text =
                      "${pickedDate.day.toString().padLeft(2, '0')}-"
                      "${pickedDate.month.toString().padLeft(2, '0')}-"
                      "${pickedDate.year}";
                }
              },
              suffixWidget: UnconstrainedBox(
                child: SizedBox(
                  height: 32, // exact height you want
                  width: 32, // exact width you want
                  child: Container(
                    decoration: BoxDecoration(
                      color: Palette.backgroundContainerColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.calendar_today,
                      color: Colors.grey,
                      size: 24,
                    ),
                  ),
                ),
              ),

              maxLines: 1,

              //  validation: (value) => validatePassword(value),
            ),
            UIHelper.verticalSpaceMedium(),

            HrmTextFormfield(
              textFormfieldBorderRadius: 10,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              titleName: "Advance End Month",
              controller: endDateController,
              labelText: 'dd-mm-yyyy',
              readOnly: true,
              onTap: () async {
                final DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );

                if (pickedDate != null) {
                  endDateController.text =
                      "${pickedDate.day.toString().padLeft(2, '0')}-"
                      "${pickedDate.month.toString().padLeft(2, '0')}-"
                      "${pickedDate.year}";
                }
              },
              suffixWidget: UnconstrainedBox(
                child: SizedBox(
                  height: 32, // exact height you want
                  width: 32, // exact width you want
                  child: Container(
                    decoration: BoxDecoration(
                      color: Palette.backgroundContainerColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.calendar_today,
                      color: Colors.grey,
                      size: 24,
                    ),
                  ),
                ),
              ),

              maxLines: 1,

              //  validation: (value) => validatePassword(value),
            ),
            UIHelper.verticalSpaceMedium(),
            HrmTextFormfield(
              textFormfieldBorderRadius: 10,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              titleName: "Tenure (Months)",
              controller: amountController,
              labelText: 'Enter Tenure',
              maxLines: 1,

              //  validation: (value) => validatePassword(value),
            ),

            const Spacer(),
            ExpandedElevatedButtonNew(
              btnHeight: screenUtils.height(context) * 0.05,
              borderRadius: 10,
              btnName: 'Submit',
              onPressed: () {
                showCustomToast(
                  context: context,
                  message: 'Submitted Successfully',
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
