import 'package:ceworkflow/app/data/enums/date_time_enum.dart';
import 'package:ceworkflow/app/utils/colors.dart';
import 'package:ceworkflow/app/utils/values.dart';
import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DateTimePickerWidget extends StatelessWidget {
  final String? selectedValue;
  final Function() onChange;
  final double width;
  final DateTimeEnum dateTimeEnum;
  const DateTimePickerWidget({super.key, required this.selectedValue, required this.onChange, this.width = 200,this.dateTimeEnum = DateTimeEnum.datePicker});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onChange,
      child: Container(
        height: CeValues.controlsHeight,
        width: width,
        alignment: Alignment.centerLeft,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            border: Border.all(color: CeColors.borderColor)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text(
                selectedValue!.isNotEmpty ? selectedValue! : (dateTimeEnum == DateTimeEnum.datePicker ? "DD/MM/YY" : "00:00 PM"),
                style: TextStyleWrapper.textStyle400(
                    color: selectedValue!.isEmpty ? CeColors.hintTextColor : CeColors.valueColor,
                    fontSize: 16
                ),
              ),
            ),

            SvgPicture.asset(dateTimeEnum == DateTimeEnum.datePicker ? "assets/images/date_picker.svg" : "assets/images/time_picker.svg")
          ],
        ),
      ),
    );
  }
}
