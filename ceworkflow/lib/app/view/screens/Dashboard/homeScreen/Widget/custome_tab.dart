import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomeTab extends StatelessWidget {
  String? tabName;
  String? tabCount;
  CustomeTab({super.key, this.tabName, this.tabCount});

  @override
  Widget build(BuildContext context) {
    return Tab(
        child: Row(
      children: [
        Text(
          tabName!,
          style: TextStyle(
            fontSize: 17.sp,
            fontWeight: AppSize.fw400,
          ),
        ),
        SizedBox(
          width: 4,
        ),
        Container(
          color: Color(0xFFF2F2F2),
          padding: EdgeInsets.only(left: 7, right: 7, top: 2, bottom: 2),
          child: Text(
            tabCount!,
              style: TextStyleWrapper.textStyle600(fontSize: 16.sp, color: Color(0xFF4D4D4D))
          ),
        ),
      ],
    ));
  }
}
