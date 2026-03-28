import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

class RadioButtonWidget<T> extends StatelessWidget {
  final List<RadioButtonData> dataList;
  final T selected;
  final dynamic Function(dynamic) onTap;
  const RadioButtonWidget({super.key, required this.dataList, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: dataList.length,
      itemBuilder: (context, index) {
        final item = dataList[index];
        return Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Expanded(
                child: RadioButtonWrapper(
                  title: dataList[index].filterData,
                  value: dataList[index].value,
                  groupValue: selected,
                  onTap: onTap,
                ),
              ),
              if (item.count >= 0)
                Text(
                  "${item.count}",
                  style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                ),
            ],
          ),
        );
      },
    );
  }
}
