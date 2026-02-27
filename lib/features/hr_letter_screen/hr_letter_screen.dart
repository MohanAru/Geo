import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:geolocationpro/common/flutter_toast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

import '../../common/custom_app_bar.dart';
import '../../common/custom_background_image.dart';
import '../../common/button.dart';
import '../../utils/color/color_code.dart';
import '../../utils/screen_sizes/screen_size.dart';
import '../../utils/space_alaignment/ui_helper.dart';

@RoutePage()
class HrLetterScreen extends StatefulHookConsumerWidget {
  const HrLetterScreen({super.key});

  @override
  ConsumerState<HrLetterScreen> createState() => _HrLetterScreenState();
}

class _HrLetterScreenState extends ConsumerState<HrLetterScreen> {
  List<bool> selectedCards = [];
  String pdfUrl =
      "https://www.adobe.com/support/products/enterprise/knowledgecenter/media/c4611_sample_explain.pdf";
  String? localPdfPath;

  @override
  void initState() {
    super.initState();
    selectedCards = List.generate(1, (_) => false);
  }

  Future<void> downloadPdf(int index) async {
    try {
      showCustomToast(
        context: context,
        message: 'Downlading PDF...',
        type: ToastType.success,
      );
      final dir = await getApplicationDocumentsDirectory();
      String savePath = "${dir.path}/hr_letter_$index.pdf";

      await Dio().download(pdfUrl, savePath);

      setState(() {
        localPdfPath = savePath;
      });
      showCustomToast(
        context: context,
        message: 'Pdf downloaded to $savePath',
        type: ToastType.success,
      );
      print('the file path ${savePath.toString()}');
    } catch (e) {
      showCustomToast(
        context: context,
        message: 'Download Failed ${e.toString()}',
        type: ToastType.error,
      );
      print("Download Failed ${e.toString()}");
    }
  }

  void openPdfViewer() {
    if (localPdfPath != null && File(localPdfPath!).existsSync()) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => PdfViewScreen(filePath: localPdfPath!),
        ),
      );
    } else {
      showCustomToast(
        context: context,
        message: 'Please download the PDF first',
        type: ToastType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BackgroundScaffold(
      appBar: CustomAppBar(
        backgroundColor: Palette.lightYellowColor,
        leftIcon: Icons.arrow_back,
        title: "HR LETTER",
        onLeftIconPressed: () {
          Navigator.pop(context);
        },
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Letter View",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Palette.activeHeadingBlack1,
                    ),
                  ),
                  ExpandedElevatedButtonNew(
                    borderRadius: 10,
                    btnName: 'Download',
                    btnWidth: screenUtils.width(context) * 0.25,
                    btnHeight: screenUtils.height(context) * 0.05,
                    textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Palette.whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                    onPressed: selectedCards.contains(true)
                        ? () => downloadPdf(0)
                        : () => showCustomToast(
                            context: context,
                            message: 'Please select an letter to download',
                            type: ToastType.error,
                          ),
                  ),
                ],
              ),
              UIHelper.verticalSpaceMedium(),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 1,
                itemBuilder: (context, index) {
                  return buildLeaveCard(
                    index: index,
                    type: "Hr",
                    days: "Menaga",
                    date: "04-06-2025",
                    status: "Pay Slip",
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLeaveCard({
    required int index,
    required String type,
    required String days,
    required String date,
    required String status,
  }) {
    return InkWell(
      onTap: openPdfViewer,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 3,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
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
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Palette.blackColor,
                      ),
                    ),
                    UIHelper.verticalSpaceExtraSmall(),
                    Text(
                      status,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Palette.greenColor,
                      ),
                    ),
                  ],
                ),
              ),
              Checkbox(
                value: selectedCards[index],
                onChanged: (value) {
                  setState(() {
                    selectedCards[index] = value ?? false;
                    if (value == true) {
                      //  downloadPdf(index);
                    }
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PdfViewScreen extends StatelessWidget {
  final String filePath;
  const PdfViewScreen({super.key, required this.filePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PDF Viewer")),
      body: PDFView(filePath: filePath),
    );
  }
}
