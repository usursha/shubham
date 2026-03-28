import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:flutter/material.dart';

class SmallCircularLoader extends StatelessWidget {
  const SmallCircularLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: const SizedBox(
        height: 18,
        width: 18,
        child: CircularProgressIndicator(
          strokeWidth: 4,
          strokeCap: StrokeCap.round,
          color: AppColor.redColor,
        ),
      ),
    );
  }
}
