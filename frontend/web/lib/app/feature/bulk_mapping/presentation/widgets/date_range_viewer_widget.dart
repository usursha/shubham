import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class DateRangeViewerWidget extends StatelessWidget {
  final String startDate;
  final String endDate;
  const DateRangeViewerWidget({super.key, required this.startDate, required this.endDate});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      decoration: BoxDecoration(color: ColorWrapper.lightPurpleColor, borderRadius: BorderRadius.circular(4)),
      child: Text.rich(TextSpan(children: [
        TextSpan(text: "Date Range:", style: TextStyleWrapper.textStyle400(fontSize: 14, color: ColorWrapper.onLayerPrimary)),
        const WidgetSpan(
            child: SizedBox(
          width: 4,
        )),
        TextSpan(text: "$startDate -  $endDate", style: TextStyleWrapper.textStyle600(fontSize: 14, color: ColorWrapper.chartIndigo))
      ])),
    );
  }
}
