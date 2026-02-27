import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/common/services/text_form_field.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

import '../../common/button.dart';

@RoutePage()
class ApplyPermissionScreen extends StatefulHookConsumerWidget {
  const ApplyPermissionScreen({super.key});

  @override
  ConsumerState<ApplyPermissionScreen> createState() =>
      _ApplyPermissionScreenState();
}

class _ApplyPermissionScreenState extends ConsumerState<ApplyPermissionScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController dateController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController endTimeController = TextEditingController();
  final TextEditingController reasonController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "APPLY PERMISSION",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              HrmTextFormfield(
                textFormfieldBorderRadius: 10,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                titleName: "Request Date",
                controller: dateController,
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
                    dateController.text =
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
                titleName: "Start Time",
                controller: startTimeController,
                labelText: '--:--',
                readOnly: true,
                onTap: () async {
                  final TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );

                  if (pickedTime != null) {
                    final now = DateTime.now();
                    final formattedTime = TimeOfDay(
                      hour: pickedTime.hour,
                      minute: pickedTime.minute,
                    );

                    // Convert to AM/PM format
                    final localizations = MaterialLocalizations.of(context);
                    startTimeController.text = localizations.formatTimeOfDay(
                      formattedTime,
                      alwaysUse24HourFormat: false, // false = AM/PM format
                    );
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
                        Icons.access_time_rounded,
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
                titleName: "End Time",
                controller: endTimeController,
                labelText: '--:--',
                readOnly: true, // Prevent manual typing
                onTap: () async {
                  final TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );

                  if (pickedTime != null) {
                    final now = DateTime.now();
                    final formattedTime = TimeOfDay(
                      hour: pickedTime.hour,
                      minute: pickedTime.minute,
                    );

                    // Convert to AM/PM format
                    final localizations = MaterialLocalizations.of(context);
                    endTimeController.text = localizations.formatTimeOfDay(
                      formattedTime,
                      alwaysUse24HourFormat: false, // false = AM/PM format
                    );
                  }
                },
                suffixWidget: UnconstrainedBox(
                  child: SizedBox(
                    height: 32,
                    width: 32,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Palette.backgroundContainerColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.access_time_rounded,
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
                titleName: "Reason",
                controller: reasonController,
                labelText: 'Enter reason',
                maxLines: 1,

                //  validation: (value) => validatePassword(value),
              ),
              UIHelper.verticalSpaceMedium(),
              HrmTextFormfield(
                enabled: false,

                textFormfieldBorderRadius: 10,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                titleName: "Remaining Time",
                controller: reasonController,
                labelText: '2hours 30 minutes',
                maxLines: 1,

                //  validation: (value) => validatePassword(value),
              ),
              UIHelper.verticalSpaceLarge(),

              ExpandedElevatedButtonNew(
                backgroundColors: Palette.yellowColor,
                btnHeight: screenUtils.height(context) * 0.06,
                //  isLoading: isLoading,
                borderRadius: 10,
                borderSide: const BorderSide(color: Palette.yellowColor),

                //  isLoading: isLoading,
                btnName: "Apply",
                textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Palette.whiteColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                onPressed: () {
                  showCustomToast(
                    context: context,
                    message: 'Applied Successfully',
                    type: ToastType.success,
                  );
                  Navigator.pop(context);
                  // if (formKey.currentState!.validate()) {
                  //
                  //
                  // }
                },
              ),
              UIHelper.verticalSpaceMedium(),
              ExpandedElevatedButtonNew(
                backgroundColors: Palette.whiteColor,
                btnHeight: screenUtils.height(context) * 0.06,

                borderRadius: 10,
                borderSide: const BorderSide(color: Palette.yellowColor),

                //  isLoading: isLoading,
                btnName: "Close",
                textStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Palette.yellowColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                onPressed: () {
                  // if (formKey.currentState!.validate()) {
                  //
                  //
                  // }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
