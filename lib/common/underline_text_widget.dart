import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

class UnderlinedTitle extends StatelessWidget {
  final String text;

  const UnderlinedTitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    // Measure the text width using TextPainter
    final textStyle = Theme.of(context).textTheme.bodyLarge?.copyWith(
      color: Palette.blackColor,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    );

    final textPainter = TextPainter(
      text: TextSpan(text: text, style: textStyle),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout(); // layout to calculate size

    final textWidth = textPainter.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: textStyle),
        const SizedBox(height: 4),
        Container(width: textWidth, height: 2, color: Palette.yellowColor1),
      ],
    );
  }
}
