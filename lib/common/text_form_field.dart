import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:geolocationpro/utils/color/color_code.dart';

class HrmTextFormfield extends StatelessWidget {
  const HrmTextFormfield({
    super.key,
    required TextEditingController controller,
    this.labelText,
    this.validation,
    this.keyboardType,
    this.maxLength,
    this.titleName,
    this.onChanged,
    this.prefixWidget,
    this.suffixWidget,
    this.textAlign,
    this.obsecureText = false,
    this.textStyle,
    this.focusNode,
    this.readOnly,
    this.onTap,
    this.showAsterisk = false,
    this.maxLines,
    this.textFormFieldBorderColor,
    this.textFormfieldBorderRadius,
    this.errorText,
    this.inputFormatters,
    this.autovalidateMode,
    this.textCapitalization,
    this.fillColor = Palette.whiteColor,
    this.cursorCol,
    this.boxshadow,
    this.contentPadding,
    this.enabled = true,
  }) : _nameTextController = controller;

  final TextEditingController _nameTextController;
  final String? labelText;
  final String? Function(String?)? validation;
  final String? titleName;
  final bool showAsterisk;
  final TextInputType? keyboardType;
  final int? maxLength;
  final Widget? prefixWidget;
  final bool? obsecureText;
  final Widget? suffixWidget;
  final TextAlign? textAlign;
  final Function(String)? onChanged;
  final FocusNode? focusNode;
  final TextStyle? textStyle;
  final Function()? onTap;
  final bool? readOnly;
  final int? maxLines;
  final Color? fillColor;
  final double? textFormfieldBorderRadius;
  final Color? textFormFieldBorderColor;
  final String? errorText;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization? textCapitalization;
  final AutovalidateMode? autovalidateMode;
  final Color? cursorCol;
  final List<BoxShadow>? boxshadow;
  final EdgeInsetsGeometry? contentPadding;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Theme(
          data: Theme.of(context).copyWith(
            textSelectionTheme: const TextSelectionThemeData(
              selectionColor: Colors.transparent,
              selectionHandleColor: Colors.transparent,
            ),
          ),
          child: TextFormField(
            // autocorrect: false,
            // enableSuggestions: false,
            selectionControls: null,
            enabled: enabled,
            focusNode: focusNode,
            maxLines: maxLines,
            onTap: onTap,
            obscureText: obsecureText ?? false,
            cursorColor: cursorCol,
            inputFormatters:
                inputFormatters ??
                [LengthLimitingTextInputFormatter(maxLength)],
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: Palette.blackColor,
              overflow: TextOverflow.ellipsis,
            ),

            readOnly: readOnly ?? false,
            controller: _nameTextController,
            textInputAction: TextInputAction.next,
            maxLength: maxLength,
            autovalidateMode: autovalidateMode,
            textCapitalization: textCapitalization ?? TextCapitalization.none,
            keyboardType: keyboardType ?? TextInputType.text,
            textAlign: textAlign ?? TextAlign.start,
            decoration: InputDecoration(
              alignLabelWithHint: true,
              label: RichText(
                text: TextSpan(
                  text: labelText ?? "",
                  style: const TextStyle(
                    fontSize: 16,
                    fontFamily: 'RethinkSans',
                    fontWeight: FontWeight.w400,
                    color: Palette.blackColor,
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
              counterText: '',
              labelStyle: const TextStyle(
                fontSize: 16,
                fontFamily: 'RethinkSans',
                fontWeight: FontWeight.w400,
                color: Palette.blackColor,
              ),
              errorText: errorText,
              errorStyle: const TextStyle(
                color: Palette.redColor,
                fontSize: 12,
              ),
              prefixIcon: prefixWidget != null
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: prefixWidget,
                    )
                  : null,
              prefixIconColor: Palette.primary,
              suffixIcon: suffixWidget != null
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: suffixWidget,
                    )
                  : null,
              suffixIconColor: Palette.primary,
              contentPadding:
                  contentPadding ??
                  const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
              filled: true,
              fillColor: enabled ? fillColor : Palette.whiteColor,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  textFormfieldBorderRadius ?? 50,
                ),
                borderSide: BorderSide(
                  color: textFormFieldBorderColor ?? Palette.textFormFieldColor,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  textFormfieldBorderRadius ?? 50,
                ),
                borderSide: BorderSide(
                  color: textFormFieldBorderColor ?? Palette.textFormFieldColor,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  textFormfieldBorderRadius ?? 50,
                ),
                borderSide: const BorderSide(color: Palette.redColor),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  textFormfieldBorderRadius ?? 50,
                ),
                borderSide: const BorderSide(color: Palette.redColor),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  textFormfieldBorderRadius ?? 50,
                ),
                borderSide: const BorderSide(color: Palette.blackColor),
              ),
              border: InputBorder.none,
              floatingLabelBehavior: FloatingLabelBehavior.never,
            ),
            onChanged: (value) {
              final cleaned = value.trimRight();
              if (value != cleaned) {
                _nameTextController.value = _nameTextController.value.copyWith(
                  text: cleaned,
                  selection: TextSelection.collapsed(offset: cleaned.length),
                );
              }
              onChanged?.call(cleaned);
            },

            // onChanged: (value) {
            //
            //   // _nameTextController.selection = TextSelection.fromPosition(
            //   //   TextPosition(offset: _nameTextController.text.length),
            //   // );
            //
            //   if (onChanged != null) {
            //
            //       onChanged!(_nameTextController.text);
            //   }
            // },
            validator: validation,
          ),
        ),
      ],
    );
  }
}
