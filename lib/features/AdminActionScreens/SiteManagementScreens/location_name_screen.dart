import 'package:flutter/material.dart';
import 'package:geolocationpro/common/commonButon.dart';
import 'package:geolocationpro/common/services/text_form_field.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';
import 'package:geolocationpro/utils/themes/app_theme.dart';

class LocationNameScreen extends StatefulWidget {
  final void Function(String name) onContinue;

  const LocationNameScreen({super.key, required this.onContinue});

  @override
  State<LocationNameScreen> createState() => _LocationNameScreenState();
}

class _LocationNameScreenState extends State<LocationNameScreen> {
  final TextEditingController controller = TextEditingController();

  bool isValid = false;

  @override
  void initState() {
    super.initState();

    controller.addListener(() {
      final text = controller.text.trim();
      if (text.isNotEmpty != isValid) {
        setState(() {
          isValid = text.isNotEmpty;
        });
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        title: Text("Location Name", style: AppTheme.headingStyle(context)),
      ),
      body: Container(
        color: Palette.whiteColor,
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // TextField(
            //   controller: controller,
            //   decoration: const InputDecoration(
            //     labelText: "Enter location name",
            //     border: OutlineInputBorder(),
            //   ),
            // ),
            HrmTextFormfield(
              controller: controller,
              textFormFieldBorderColor: Palette.borderColor,
              labelText: "Enter location name",
              autovalidateMode: AutovalidateMode.onUserInteraction,
              textFormfieldBorderRadius: 12,
              // showAsterisk: true,
              prefixWidget: Icon(
                Icons.add_location_alt,
                color: Palette.primary,
              ),
              // keyboardType: TextInputType.emailAddress,
              validation: (value) {
                if (value == null || value.trim().isEmpty) {
                  return "Field cannot be empty";
                }
              },
            ),

            // HrmTextFormfield(
            //   controller: controller,
            //   labelText: "Enter location name",
            //   textFormfieldBorderRadius: 12,
            //   // showAsterisk: true,
            //   prefixWidget: Icon(Icons.email_outlined, color: Palette.primary),
            //   keyboardType: TextInputType.emailAddress,
            //   validation: (value) {
            //     if (value == null || value.trim().isEmpty) {
            //       return "Field cannot be empty";
            //     }
            //   },
            // ),
            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: PrimaryActionButton(
                label: 'Proceed to Map',
                onPressed: isValid
                    ? () {
                        widget.onContinue(controller.text.trim());
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
