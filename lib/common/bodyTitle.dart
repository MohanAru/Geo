import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

class BodyTile extends StatelessWidget {
  final String title;
  final Color? color;
  final FontWeight fontWeight;
  final double? fontSize;
  final bool showAsterisk;

  const BodyTile({
    super.key,
    required this.title,
    this.color,
    this.showAsterisk = false,
    this.fontWeight = FontWeight.bold,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RichText(
          text: TextSpan(
            text: title ?? "",
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: fontWeight,
              color: color ?? Palette.blackColor,
              fontSize: fontSize,
            ),
            children: showAsterisk
                ? [
                    TextSpan(
                      text: " *",
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ]
                : [],
          ),
        ),
        // Text(
        //   title,
        //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
        //         fontWeight: fontWeight,
        //         color: color ?? Palette.blackColor,
        //         fontSize: fontSize,
        //       ),
        // ),
      ],
    );
  }
}
