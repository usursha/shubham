import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomeTabAssignedAtm extends StatelessWidget {
  String? tabName;
  CustomeTabAssignedAtm({super.key, this.tabName});

  @override
  Widget build(BuildContext context) {
    return Tab(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          tabName!,
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: AppSize.fw400,
          ),
        ),
      ],
    ));
  }
}
