import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../models/telemetry/telemetry_model.dart';

class TextFormFieldWidget extends StatelessWidget {
  TextEditingController controller;
  String hintText;
  Widget prefixIcon;
  Widget suffixIcon;
  bool obscureText;
  WidgetRef ref;
  String? Function(String?) validator;
  TextFormFieldWidget({super.key, required this.controller, required this.hintText, required this.prefixIcon, required this.suffixIcon, required this.validator,required this.ref, this.obscureText = false});

  @override
  Widget build(BuildContext context) {
    return  TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      onTap: (){
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "Login Screen",
            action: "Tapped on Searchbar with hint text $hintText"
        ));
      },
      onChanged: (value){
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "Login Screen",
            action: "Tapped on Searchbar with text ${value}"
        ));
      },
      decoration: InputDecoration(
          fillColor: ColorWrapper.backgroundColor,
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius:
            new BorderRadius.circular(10.0),
            borderSide: new BorderSide(
                color: ColorWrapper.backgroundColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius:
            new BorderRadius.circular(10.0),
            borderSide: new BorderSide(
                color: ColorWrapper.backgroundColor),
          ),
          border: new OutlineInputBorder(
            borderRadius:
            new BorderRadius.circular(10.0),
            borderSide: new BorderSide(),
          ),
          hintText: hintText,
          hintStyle: TextStyleWrapper.textStyle400(
              fontSize: 16.sp,
              color: ColorWrapper.controlBorderColor
          ),
          contentPadding: const EdgeInsets.only(
            left: 12,
            right: 12,
            top: 12.5,
            bottom: 12.5,
          ),
          prefixIcon: Padding(
            padding: const EdgeInsets.only(
                top: 14.0,
                bottom: 14.0,
                left: 14,
                right: 8),
            child: prefixIcon,
          ),
        suffixIcon: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: suffixIcon,
        ),
      ),
    );
  }
}
