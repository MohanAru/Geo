import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/screen_sizes/screen_size.dart';

class ExpandedElevatedButtonNew extends HookWidget {
  final String btnName;
  final VoidCallback onPressed;
  final double borderRadius;
  final Color? backgroundColors;
  final Color? textcolor;
  final bool? isLoading;
  final double? btnWidth;
  final double? btnHeight;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? margin;
  final BorderSide? borderSide;
  const ExpandedElevatedButtonNew({
    super.key,
    required this.btnName,
    required this.onPressed,
    this.borderRadius = 40.0,
    this.backgroundColors,
    this.isLoading,
    this.btnWidth,
    this.btnHeight,
    this.textcolor,
    this.textStyle,
    this.margin,
    this.borderSide,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = useButtonStyle(
      borderRadius,
      backgroundColors,
      isLoading: isLoading,
      borderSide: borderSide,
    );
    return Container(
      margin: margin ?? EdgeInsets.zero,
      width: btnWidth ?? screenUtils.width(context) * 1,
      height: btnHeight ?? 55,
      child: ElevatedButton(
        onPressed: (isLoading ?? false) ? null : onPressed,
        style: buttonStyle,
        child: (isLoading ?? false)
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Palette.primary,
                  strokeWidth: 3,
                ),
              )
            : FittedBox(
                child: Text(
                  btnName,
                  style:
                      textStyle ??
                      Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.whiteColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
      ),
    );
  }
}

ButtonStyle useButtonStyle(
  double borderRadius,
  Color? backgroundColors, {
  bool? isLoading,
  BorderSide? borderSide,
}) {
  return ElevatedButton.styleFrom(
    disabledBackgroundColor: Palette.greyColor,
    backgroundColor: (isLoading ?? false)
        ? Palette.greyColor
        : (backgroundColors ?? Palette.primary),
    shape: RoundedRectangleBorder(
      side: borderSide ?? BorderSide.none,
      borderRadius: BorderRadius.circular(borderRadius),
    ),
    elevation: 4,
  ).copyWith(
    shadowColor: WidgetStatePropertyAll<Color>(Colors.black.withOpacity(0.8)),
    elevation: const WidgetStatePropertyAll<double>(4),
  );
}
