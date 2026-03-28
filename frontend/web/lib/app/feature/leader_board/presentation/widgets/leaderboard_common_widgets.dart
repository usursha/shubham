import 'dart:ui';

import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:ops360/commons/images/images.dart';

class LeaderboardCommonWidgets{

  static String rankPath({required int rank}) {
    try {
      Map<int, String> rankIconMap = {
        1: Images.rankOne,
        2: Images.rankTwo,
        3: Images.rankThree
      };
      return rankIconMap[rank] ?? "";
    } catch (e) {
      return "";
    }
  }


  static Color bodyColor({required int rank}) {
    try {
      Map<int, Color> colorMap = {
        1: ColorWrapper.lightYellow,
        2: ColorWrapper.lightGreyColor,
        3: ColorWrapper.yellowBrownBodyColor
      };
      return colorMap[rank] ?? ColorWrapper.whiteColor;
    } catch (e) {
      return ColorWrapper.whiteColor;
    }
  }

}
