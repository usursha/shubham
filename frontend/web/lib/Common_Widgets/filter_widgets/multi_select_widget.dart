import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/checkbox_wrapper/checkbox_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

class MultiSelectWidget extends StatelessWidget {
  final List<CheckboxData2> checkboxDataList;
  final void Function(String label, bool isChecked) onChanged;

  const MultiSelectWidget({
    super.key,
    required this.checkboxDataList,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: checkboxDataList.length,
      itemBuilder: (context, index) {
        final item = checkboxDataList[index];
        return Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: CheckBoxWrapper(
                    iconHeight: 16,
                    iconWidth: 16,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    title: item.label,
                    value: item.isChecked,
                    color: Colors.red,
                    // The callback reports the change up to the parent
                    onChanged: (newValue) {
                      onChanged(item.label, newValue ?? false);
                    },
                  ),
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
