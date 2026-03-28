import 'package:flutter/cupertino.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      const Gap(18),
      Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Reports",
            style: TextStyleWrapper.textStyle600(fontSize: 14,color: ColorWrapper.breadCrumbsColor),
          ),
          SvgPicture.asset("assets/images/arrow.svg",color: const Color(0XFF838383),width: 6,height: 11,)
        ],
      ),
    ],);
  }
}
