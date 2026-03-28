import 'package:ceworkflow/app/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../Controllers/telemetry/telemetry_controller.dart';
import '../../models/telemetry/telemetry_model.dart';

class CustomButtonWidget extends StatelessWidget {
  String text;
  String screenName;
  bool isLoading;
  WidgetRef ref;
  double height;
  Function() onClick;
  CustomButtonWidget({super.key, required this.text, required this.onClick, this.isLoading = false, this.height = 50, required this.screenName, required this.ref});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        ref.read(telemetryServiceController).collectEvent(CollectEvents(
            screen: "$screenName",
            action: "$text clicked"
        ));
        onClick();} ,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: CeColors.buttonColor,
          borderRadius: BorderRadius.all(Radius.circular(12))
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
                color: ColorWrapper.whiteColor,
              ),
        ),
      ),
    );
  }
}
