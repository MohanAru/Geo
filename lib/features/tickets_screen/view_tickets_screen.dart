import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/button.dart';
import 'package:geolocationpro/common/custom_app_bar.dart';
import 'package:geolocationpro/common/custom_background_image.dart';
import 'package:geolocationpro/common/custom_dropown_widget.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:geolocationpro/common/services/text_form_field.dart';
import 'package:geolocationpro/constants/asset_images.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
// import 'package:geolocationpro/view/router/router.dart';

@RoutePage()
class ViewTicketsScreen extends StatefulHookConsumerWidget {
  const ViewTicketsScreen({super.key});

  @override
  ConsumerState<ViewTicketsScreen> createState() => _ViewTicketsScreenState();
}

class _ViewTicketsScreenState extends ConsumerState<ViewTicketsScreen> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController projectNameController = TextEditingController();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priorityController = TextEditingController();
  final TextEditingController fromDateController = TextEditingController();
  final TextEditingController toDateController = TextEditingController();
  final TextEditingController assigneeController = TextEditingController();

  final List<String> priority = ["High", "Medium", "Low"];
  String? selectedPriorityType;

  final List<String> taskCompletion = ["InProgress", "Completed"];
  String? selectedTaskCompletion;
  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "TICKETS",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 24),

        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    child: Text(
                      'View Ticket',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ],
              ),

              UIHelper.verticalSpaceMedium(),
              HrmTextFormfield(
                textFormfieldBorderRadius: 10,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                titleName: "Project Name",
                controller: projectNameController,
                labelText: 'HRM',
                maxLines: 1,
                enabled: false,

                //  validation: (value) => validatePassword(value),
              ),
              UIHelper.verticalSpaceMedium(),
              HrmTextFormfield(
                textFormfieldBorderRadius: 10,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                titleName: "Ticket Title",
                controller: titleController,
                labelText: 'Enter a Ticket',
                maxLines: 1,
                enabled: false,

                //  validation: (value) => validatePassword(value),
              ),
              UIHelper.verticalSpaceMedium(),
              HrmTextFormfield(
                textFormfieldBorderRadius: 10,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                titleName: "Task Description",
                controller: descriptionController,
                labelText: 'Enter Task Description',
                maxLines: 1,
                enabled: false,

                //  validation: (value) => validatePassword(value),
              ),
              UIHelper.verticalSpaceMedium(),

              CustomDropdown<String>(
                label: "Priority",
                hint: "Choose Priority",
                items: priority,
                value: selectedPriorityType,
                onChanged: (val) {
                  setState(() => selectedPriorityType = val);
                },
              ),

              UIHelper.verticalSpaceMedium(),
              HrmTextFormfield(
                textFormfieldBorderRadius: 10,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                titleName: "From Date",
                controller: fromDateController,
                labelText: '22-07-2025',
                readOnly: true,
                enabled: false,
                onTap: () async {
                  final DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2100),
                  );

                  if (pickedDate != null) {
                    fromDateController.text =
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
                titleName: "To Date",
                controller: toDateController,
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
                    toDateController.text =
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
                titleName: "Assignee",
                controller: assigneeController,
                labelText: 'Prabhudharan',
                maxLines: 1,
                enabled: false,

                //  validation: (value) => validatePassword(value),
              ),
              UIHelper.verticalSpaceMedium(),
              CustomDropdown<String>(
                label: "Progress",
                hint: "Select",
                items: taskCompletion,
                value: selectedTaskCompletion,
                onChanged: (val) {
                  setState(() => selectedTaskCompletion = val);
                },
              ),
              UIHelper.verticalSpaceLarge(),
              ExpandedElevatedButtonNew(
                btnHeight: screenUtils.height(context) * 0.05,
                btnWidth: screenUtils.width(context) * 0.4,
                borderRadius: 10,
                btnName: 'Submit',
                textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Palette.blackColor,
                  //  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                onPressed: () {
                  showCustomToast(
                    context: context,
                    message: 'Modified Successfully',
                    type: ToastType.success,
                  );
                  Navigator.pop(context);
                },
              ),
              UIHelper.verticalSpaceMedium(),
            ],
          ),
        ),
      ),
    );
  }
}
