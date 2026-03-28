import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:ops360/Common_Widgets/raw_scrollbar_widget.dart';
import 'package:ops360/Common_Widgets/table_widgets/table_column_widget.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_list/team_lblist_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/team_leaderboard_table_footer.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/widgets/team_leaderboard_table_rows.dart';

class TeamLeaderboardTable extends StatelessWidget {
  final List<String> headers;
  final List<double> constraints;

  TeamLeaderboardTable({super.key, required this.headers, required this.constraints})
      : assert(headers.length == constraints.length, "headers length and constraints length should be same");

  double get tableWidth => constraints.fold(0, (prev, elem) => prev + elem);
  final controllerHorizontal = ScrollController();
  final controllerVertical = ScrollController();

  @override
  Widget build(BuildContext context) {
    var teamLbBloc = context.read<TeamLBListBloc>();

    return RawScrollbarWidget(
      controller: controllerHorizontal,
      scrollbarOrientation: ScrollbarOrientation.bottom,
      child: RawScrollbarWidget(
        controller: controllerVertical,
        scrollbarOrientation: ScrollbarOrientation.right,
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
                // AtmStatusTable(controller: controllerVertical),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 410),
                  child: RawScrollbarWidget(
                    controller: controllerVertical,
                    scrollbarOrientation: ScrollbarOrientation.right,
                    child: TeamLeaderboardTableRows(
                      constraints: constraints,
                      controllerHorizontal: controllerVertical,
                    ),
                  ),
                ),
                BlocBuilderWrapper<TeamLBListBloc, TeamLBListState>(
                  onLoading: (p0, p1) => const SizedBox.shrink(),
                  onError: (p0, p1) => const SizedBox.shrink(),
                  onSuccess: (context, state) {
                    var list = teamLbBloc.searchController.text.trim().isEmpty
                        ? teamLbBloc.state.teamLBList
                        : teamLbBloc.state.searchedList;

                    if (list.isEmpty || list.length == 1) {
                      return const SizedBox.shrink();
                    }
                    return TeamLeaderboardTableFooter(
                      results: '${list.length}',
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
