import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class CustomDropdown extends StatelessWidget {
  final List<String> items;
  final String? selectedItem;
  final ValueChanged<String?>? onChanged;
  final String hintText;
  final Widget? leadingIcon;
  final Widget? trailingIcon;
  final double width;
  final Color backgroundColor;
  final Color borderColor;

  const CustomDropdown({
    super.key,
    required this.items,
    this.selectedItem,
    required this.onChanged,
    this.hintText = "Select an item",
    this.leadingIcon,
    this.trailingIcon,
    required this.width,
    this.backgroundColor = Colors.white,
    this.borderColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40, // Fixed height
      width: width, // Customizable width
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8), // Circular border
        border: Border.all(color: borderColor, width: 1),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10), // Minimal padding
      child: Row(
        children: [
          if (leadingIcon != null) leadingIcon!,
          const SizedBox(width: 8), // Spacing between icon and dropdown
          Expanded(
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: selectedItem,
                hint: Text(
                  hintText,
                  style: const TextStyle(fontSize: 14),
                ),
                items: items.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item,style: TextStyleWrapper.textStyle400(fontSize: 15,color: ColorWrapper.onLayerPrimary),),
                  );
                }).toList(),
                onChanged: onChanged,
                icon: trailingIcon ?? const Icon(Icons.arrow_drop_down), // Customizable trailing icon
              ),
            ),
          ),
        ],
      ),
    );
  }
}
