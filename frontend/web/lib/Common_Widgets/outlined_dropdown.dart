import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Common_Widgets/normal_dropdown.dart';
import 'package:ops360/Utils/Constants/colors.dart';

class OutlinedDropdown extends StatelessWidget {
  final String? label;
  final IconData icon;
  final List<String> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;
  final bool enabled;

  const OutlinedDropdown(
      {super.key,
      this.label,
      this.icon = Icons.arrow_drop_down,
      required this.items,
      this.selectedValue,
      this.onChanged,
      this.enabled = true});

  @override
  Widget build(BuildContext context) {
    return NormalDropdown(
        items: items,
        icon: Icons.keyboard_arrow_down_rounded,
        label: label,
        enabled: enabled,
        selectedValue: selectedValue,
        onChanged: onChanged,
        iconColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return AppColor.greyExtraLightColor.withOpacity(0.3);
          }
          return AppColor.redColor;
        }),
        textStyle: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return GoogleFonts.lato(
                textStyle:
                    TextStyle(color: AppColor.blackColor.withOpacity(0.3)));
          }
          return GoogleFonts.lato(
              textStyle: const TextStyle(color: AppColor.blackColor));
        }),
        labelStyle: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return GoogleFonts.lato(
                textStyle: TextStyle(
                    fontWeight: FontWeight.bold, color: AppColor.blackColor));
          }
          return GoogleFonts.lato(
              textStyle: const TextStyle(
                  fontWeight: FontWeight.bold, color: AppColor.blackColor));
        }),
        shape: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.disabled)) {
            return BoxDecoration(
                color: AppColor.greyExtraLightColor.withOpacity(0.3),
                borderRadius: const BorderRadius.all(Radius.circular(8)));
          }
          return const BoxDecoration(
              color: Colors.transparent,
              border: Border(
                  right: BorderSide(
                      color: AppColor.greyExtraLightColor,
                      style: BorderStyle.solid,
                      width: 1),
                  left: BorderSide(
                      color: AppColor.greyExtraLightColor,
                      style: BorderStyle.solid,
                      width: 1),
                  bottom: BorderSide(
                      color: AppColor.greyExtraLightColor,
                      style: BorderStyle.solid,
                      width: 1),
                  top: BorderSide(
                      color: AppColor.greyExtraLightColor,
                      style: BorderStyle.solid,
                      width: 1)),
              borderRadius: BorderRadius.all(Radius.circular(8)));
        }));
  }
}
