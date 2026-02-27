import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final BoxFit fit;

  const AppLogo({
    super.key,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Text("");

    // Image.asset(
    //   'assets/images/logopng.png',
    //   width: width ?? screenWidth * 0.5, // Default: half the screen width
    //   height: height,
    //   fit: fit,
    // );
  }
}
