import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_column_widget.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_filter/scorecard_filter_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_list/scorecard_list_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/widgets/scorecard_table_row.dart';

class ScorecardTable extends StatelessWidget {
  final List<String> headers;
  final List<double> constraints;

  const ScorecardTable({
    super.key,
    required this.headers,
    required this.constraints,
  }) : assert(headers.length == constraints.length, "headers length and constraints length should be same");

  double get tableWidth => constraints.fold(0, (prev, elem) => prev + elem);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: tableWidth,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
      child: BlocBuilderWrapper<ScorecardFilterBloc, ScorecardFilterState>(
        onSuccess: (context, filterState) {
          log("Filter State list $filterState");
          return BlocBuilderWrapper<ScorecardListBloc, ScorecardListState>(
            onSuccess: (context, listState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TableColumnList(headers: headers, constraints: constraints),
                  Flexible(
                    child: ScorecardTableRow(
                      constraints: constraints,
                      rows: listState.userIncentiveList ?? filterState.scoreCardFilter!.userIncentives,
                    ),
                  )
                ],
              );
            },
          );
        },
      ),
    );
  }
}
