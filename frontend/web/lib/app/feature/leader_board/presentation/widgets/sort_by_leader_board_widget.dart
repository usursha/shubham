import 'package:flutter/material.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:ops360/app/feature/my_scorecard/data/models/scorecard_filter_model.dart';

import '../../data/models/filter_data_response.dart';

class SortByLeaderBoardWidget extends StatelessWidget {
  final List<SortFilterList>? sortingDataList;
  final int selectedSortId;
  final dynamic Function(dynamic) onTap;
  const SortByLeaderBoardWidget(
      {super.key,
        required this.sortingDataList,
        required this.selectedSortId,
        required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: sortingDataList?.length,
      itemBuilder: (context, index) {
        return RadioButtonWrapper(
          title: sortingDataList?[index].filterData.toString() ?? "",
          value: sortingDataList?[index].sortId,
          groupValue: selectedSortId,
          onTap: onTap,
        );
      },
    );
  }
}
