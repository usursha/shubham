import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OldVersionScreen extends StatelessWidget {
  final String CurrentVersion;
  final String NewVersion;
  OldVersionScreen({super.key, required this.CurrentVersion, required this.NewVersion});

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
                SvgPicture.asset("assets/figma_2/icons/error_icon_outline.svg",width: 50,),
                const SizedBox(height: 16,),
                Text(
                  "Outdated App Version",
                  style: TextStyleWrapper.textStyle600(
                      color: ColorWrapper.onLayerDanger,
                      fontSize: 17.sp
                  ),
                ),
                const SizedBox(height: 50,),
                Text(
                  "You are using an older version of the app ($CurrentVersion). The latest available version is $NewVersion.",
                  maxLines: 10,
                  textAlign: TextAlign.center,
                  style: TextStyleWrapper.textStyle600(
                      color: ColorWrapper.onLayerSecondary,
                      fontSize: 16.sp
                  ),
                ),
                const SizedBox(height: 16,),
                Text(
                  "Please update to the latest version to ensure optimal performance and access to new features.",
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
