import 'package:flutter/material.dart';
import 'package:geolocationpro/utils/color/color_code.dart';
import 'package:geolocationpro/utils/space_alaignment/ui_helper.dart';

class CustomDropdown<T> extends StatelessWidget {
  final String label;
  final String hint;
  final List<T> items;
  final T? value;
  final Function(T?) onChanged;
  final Color borderColor;

  const CustomDropdown({
    super.key,
    required this.label,
    required this.hint,
    required this.items,
    required this.value,
    required this.onChanged,
    this.borderColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label text at the top
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Palette.activeHeadingBlack2,
          ),
        ),
        UIHelper.verticalSpaceSmall(),

        /// Dropdown field
        Material(
          elevation: 4,
          borderRadius: BorderRadius.circular(12),
          shadowColor: Colors.black.withOpacity(0.2),

          child: DropdownButtonFormField<T>(
            dropdownColor: Colors.white, // <- sets dropdown menu background
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              hintText: hint,
              hintStyle: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: Palette.greyColor),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: borderColor),
                borderRadius: BorderRadius.circular(12),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: borderColor, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              border: OutlineInputBorder(
                borderSide: BorderSide(color: borderColor),
                borderRadius: BorderRadius.circular(12),
              ),
              suffixIcon: const Icon(Icons.arrow_drop_down),
            ),
            value: value,
            onChanged: onChanged,
            items: items
                .map(
                  (item) => DropdownMenuItem<T>(
                    value: item,
                    child: Text(
                      item.toString(),
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Palette.blackColor,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}
