import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DebugModeScreen extends StatelessWidget {
  const DebugModeScreen({super.key});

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
                children: [
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                    
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset("assets/figma_2/icons/error_icon_outline.svg",width: 50,),
                            const SizedBox(height: 16,),
                            Text(
                              "Debug Mode Detected",
                              style: TextStyleWrapper.textStyle600(
                                color: ColorWrapper.onLayerDanger,
                                fontSize: 17.sp
                              ),
                            ),
                          ],
                        ),
                    
                        const SizedBox(height: 50,),
                        Text(
                          "Your device is currently running in Developer Mode, which may affect app performance or functionality.To disable it, go to:",
                          maxLines: 10,
                          textAlign: TextAlign.center,
                          style: TextStyleWrapper.textStyle600(
                              color: ColorWrapper.onLayerSecondary,
                              fontSize: 16.sp
                          ),
                        ),
                        const SizedBox(height: 8,),
                        Text(
                          "Settings → Additional Settings → Developer Options → Turn Off Developer Mode",
                          maxLines: 10,
                          textAlign: TextAlign.center,
                          style: TextStyleWrapper.textStyle600(
                              color: ColorWrapper.onLayerPrimary,
                              fontSize: 16.sp
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "Note: These steps may vary slightly depending on your device model and manufacturer.",
                    maxLines: 10,
                    textAlign: TextAlign.center,
                    style: TextStyleWrapper.textStyle600(
                        color: ColorWrapper.onLayerDanger,
                        fontSize: 15.sp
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
