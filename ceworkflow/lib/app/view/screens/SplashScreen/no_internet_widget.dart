import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/view/shared/custom_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NoInternetWidget extends StatelessWidget {
  Function() onRefresh;
  final WidgetRef ref;
  NoInternetWidget({super.key, required this.onRefresh, required this.ref});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center ,
        mainAxisSize: MainAxisSize.max,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SvgPicture.asset("assets/images/no_internet_image.svg"),
              SvgPicture.asset("assets/images/no_internet_icon.svg")
            ],
          ),

          SizedBox(height: 3.h,),

          Text(
            "No Internet Connection",
            style: TextStyleWrapper.textStyle600(fontSize: 18.sp),
          ),

          SizedBox(height: 1.h,),

          Text(
            "Check your connection or try again.",
            style: TextStyleWrapper.textStyle400(fontSize: 16.sp,color: CeColors.grayColor),
          ),

          SizedBox(height: 10.h,),

          CustomButtonWidget(
              ref: ref,
              screenName: "No Internet Screen",
              text: "Retry",
              onClick: onRefresh
          ),

        ],
      ),
    );
  }
}
