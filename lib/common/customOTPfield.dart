import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:pinput/pinput.dart';

class CustomPinInput extends StatefulWidget {
  final TextEditingController controller;
  final int length;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onCompleted;
  final bool obscure;

  const CustomPinInput({
    super.key,
    required this.controller,
    this.length = 6,
    this.validator,
    this.onCompleted,
    this.obscure = true,
  });

  @override
  State<CustomPinInput> createState() => _CustomPinInputState();
}

class _CustomPinInputState extends State<CustomPinInput> {
  String? errorText;

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 55,
      height: 55,
      textStyle: const TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 20,
        color: Colors.black,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: errorText != null
              ? Palette.redColor
              : Palette.textFormFieldColor,
          width: 1.5,
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pinput(
          controller: widget.controller,
          length: widget.length,
          obscureText: widget.obscure,
          keyboardType: TextInputType.number,
          onCompleted: widget.onCompleted,
          validator: (value) {
            final result = widget.validator?.call(value);
            setState(() => errorText = result);
            return result;
          },
          defaultPinTheme: defaultPinTheme,
          focusedPinTheme: defaultPinTheme.copyWith(
            decoration: defaultPinTheme.decoration?.copyWith(
              border: Border.all(
                color: errorText != null ? Palette.redColor : Palette.primary,
                width: 2,
              ),
            ),
          ),
          errorPinTheme: defaultPinTheme.copyWith(
            decoration: defaultPinTheme.decoration?.copyWith(
              border: Border.all(color: Palette.redColor, width: 2),
            ),
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 5),
          Text(
            errorText!,
            style: const TextStyle(color: Palette.redColor, fontSize: 13),
          ),
        ],
      ],
    );
  }
}
