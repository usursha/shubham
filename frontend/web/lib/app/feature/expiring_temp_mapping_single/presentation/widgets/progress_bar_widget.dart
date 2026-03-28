import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';

class ProgressBarWidget extends StatelessWidget {
  const ProgressBarWidget({
    super.key,
    required this.progressValue,
  });
  final double progressValue;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox.square(
          dimension: 40,
          child: CircularProgressIndicator(
            value: progressValue / 100,
            backgroundColor: ColorWrapper.greyColor2,
            color: Color(0xFFD63D3D),
            // backgroundColor: Colors.grey.shade300,
            // valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),

            strokeWidth: 6.0,
            strokeCap: StrokeCap.round,
          ),
        ),
        Text(
          '$progressValue%',
          style: TextStyleWrapper.textStyle500(fontSize: 11),
        ),
      ],
    );
  }
}
