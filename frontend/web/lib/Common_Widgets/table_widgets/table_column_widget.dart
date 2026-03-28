import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_header_item.dart';

class TableColumnList extends StatelessWidget {
  final List<String> headers;
  final List<double> constraints;

  const TableColumnList({super.key, required this.headers, required this.constraints});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: headers.length,
        itemBuilder: (BuildContext context, int index) {
          return TableHeaderItem(
            title: headers[index],
            width: constraints[index],
            height: 38,
          );
        },
      ),
    );
  }
}
