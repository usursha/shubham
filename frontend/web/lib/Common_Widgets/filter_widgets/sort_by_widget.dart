import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';

class SortByWidget extends StatelessWidget {
  final List<SortingData> sortingDataList;
  final int selectedSortId;
  final dynamic Function(dynamic) onTap;
  const SortByWidget({super.key, required this.sortingDataList, required this.selectedSortId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: sortingDataList.length,
      itemBuilder: (context, index) {
        return RadioButtonWrapper(
          title: sortingDataList[index].filterData,
          value: sortingDataList[index].sortId,
          groupValue: selectedSortId,
          onTap: onTap,
        );
      },
    );
  }
}

