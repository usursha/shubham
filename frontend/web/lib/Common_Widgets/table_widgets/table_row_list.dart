import 'package:flutter/material.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_row_item.dart';

class TableRowList extends StatelessWidget {
  final ScrollController controller;
  final List<TableRowBase> rowList;
  const TableRowList({super.key, required this.controller, required this.rowList});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        controller: controller,
        physics: const AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: rowList.length,
        separatorBuilder: (context, index) => const Divider(
              height: 0.5,
              color: ColorWrapper.borderDefault,
            ),
        itemBuilder: (context, index) {
          return Container(
            color: index.isOdd ? ColorWrapper.tableRowOdd : ColorWrapper.tableRowEven,
            height: 60,
            child: ListView(
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              children: rowList,
            ),
          );
        });
  }
}
