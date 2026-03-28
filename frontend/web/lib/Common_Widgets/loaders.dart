import 'package:flutter/material.dart';
import 'package:ops360/Utils/Constants/colors.dart';

class SmallCircularLoader extends StatelessWidget {
  const SmallCircularLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 18,
      width: 18,
      child: CircularProgressIndicator(
        strokeWidth: 4,
        strokeCap: StrokeCap.round,
        color: AppColor.redColor,
      ),
    );
  }
}
