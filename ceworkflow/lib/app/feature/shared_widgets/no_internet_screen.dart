import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NoInternetScreen extends StatelessWidget {
  const NoInternetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      context: context,
      builder: (p0, p1, p2) {
        return SizedBox(
          width: 100.w,
          height: 100.h,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset("assets/figma_2/icons/no_internet_icon.svg",width: 50,color: ColorWrapper.onLayerDanger,),
                const SizedBox(height: 16,),
                Text(
                  "No Internet Connection",
                  style: TextStyleWrapper.textStyle600(
                      color: ColorWrapper.onLayerDanger,
                      fontSize: 17.sp
                  ),
                ),
                const SizedBox(height: 50,),
                Text(
                  "You’re currently offline. Please check your internet connection and try again.",
                  maxLines: 10,
                  textAlign: TextAlign.center,
                  style: TextStyleWrapper.textStyle600(
                      color: ColorWrapper.onLayerSecondary,
                      fontSize: 16.sp
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
