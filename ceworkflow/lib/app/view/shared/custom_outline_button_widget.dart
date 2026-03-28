import 'package:ceworkflow/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class CustomOutlineButtonWidget extends StatelessWidget {
  String text;
  bool isLoading;
  double height;
  Function() onClick;
  CustomOutlineButtonWidget({super.key, required this.text, required this.onClick, this.isLoading = false, this.height = 50});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Container(
        height: height,
        decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: CeColors.redColor
            ),
            borderRadius: BorderRadius.all(Radius.circular(10))
        ),
        alignment: Alignment.center,
        width: double.infinity,
        child: isLoading! ?
        SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(
              color: Colors.white,
            )
        ) : Text(
          text,
          style: TextStyleWrapper.textStyle600(
            fontSize: 17.sp,
            color: ColorWrapper.redColor,
          ),
        ),
      ),
    );
  }
}
