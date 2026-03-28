import 'package:flutter/material.dart';
import 'package:ops360/Common_Widgets/raw_scrollbar_widget.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_column_widget.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_row_item.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_row_list.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/team_leaderboard_table_footer.dart';

class TableWrapper extends StatelessWidget {
  final List<String> headers;
  final List<TableRowBase> rows;
  final List<double> constraints;

  final String footerResults;
  final bool isFooterVisible;

  TableWrapper(
      {super.key,
      required this.headers,
      required this.rows,
      required this.constraints,
      this.footerResults = '',
      this.isFooterVisible = true})
      : assert(headers.length == constraints.length, "headers length and constraints length should be same");

  double get tableWidth => constraints.fold(0, (prev, elem) => prev + elem);
  final controllerHorizontal = ScrollController();
  final controllerVertical = ScrollController();

  @override
  Widget build(BuildContext context) {
    return RawScrollbarWidget(
      controller: controllerHorizontal,
      scrollbarOrientation: ScrollbarOrientation.bottom,
      child: SingleChildScrollView(
        controller: controllerHorizontal,
        scrollDirection: Axis.horizontal,
        physics: const ClampingScrollPhysics(),
        child: Container(
          width: tableWidth,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
          child: Column(
            children: [
              TableColumnList(headers: headers, constraints: constraints),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 410),
                child: RawScrollbarWidget(
                  controller: controllerVertical,
                  scrollbarOrientation: ScrollbarOrientation.right,
                  child: TableRowList(
                    controller: controllerVertical,
                    rowList: rows,
                  ),
                ),
              ),
              if (isFooterVisible)
                TeamLeaderboardTableFooter(
                  results: footerResults,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
