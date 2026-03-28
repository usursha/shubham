import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class IncentiveRewardInfo extends StatelessWidget {
  const IncentiveRewardInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
        '*The reward includes an incentive along with a three-month consistency bonus.',
        style: TextStyleWrapper.textStyle400(
            color: ColorWrapper.chartIndigo, fontSize: 15));
  }
}
