import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';

class NeedMoreHelpWidget extends StatelessWidget {
  const NeedMoreHelpWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 189.px,
      height: 40.px,
      margin: const EdgeInsets.only(top: 9, left: 10),
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // cornerRadiusCircular
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.16), // #00000029
            offset: const Offset(0, 2),
            blurRadius: 8,
            spreadRadius: -4,
          ),
        ],
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/images/helpfaq/phone_icon.svg',
            color: ColorWrapper.activeBackgroundColor,
            width: 20,
            height: 20,
          ),
          const SizedBox(width: 8),
          Text(
            'Need More Help?',
            style: TextStyleWrapper.textStyle400(
              fontSize: 15,
              height: 20 / 15,
              letterSpacing: -0.23,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
