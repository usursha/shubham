import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ops360/Utils/Constants/colors.dart';
import 'package:ops360/Utils/Constants/size.dart';

class BottomWidget extends StatelessWidget {
  const BottomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColor.whiteColor,
        boxShadow: [
          BoxShadow(
            color: AppColor.blackColor,
            blurRadius: 2.0,
            spreadRadius: 0.0,
            offset: Offset(2.0, 2.0), // shadow direction: bottom right
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5, bottom: 5),
            child: Row(
              children: [
                Text(
                  "Copyright © 2024 Hitachi Payment Services Pvt. Ltd.  All rights reserved.",
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: AppSize.fw400,
                      color: AppColor.bottomColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8),
            child: Container(
              height: 15,
              width: 1,
              color: AppColor.greyLightColor,
            ),
          ),
          Text(
            "Powered by",
            style: GoogleFonts.lato(
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: AppSize.fw400,
                color: AppColor.bottomColor,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 8, right: 38, top: 3),
            child: Image(
              height: 13,
              image: Svg(
                'assets/images/Logo.svg',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
