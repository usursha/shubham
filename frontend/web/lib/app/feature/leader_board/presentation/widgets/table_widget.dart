import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:gap/gap.dart';
import 'package:ops360/app/feature/leader_board/presentation/bloc/leaderboard/leader_board_bloc.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/custom_table_item_widget.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/custom_table_header_item.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/app/feature/leader_board/presentation/widgets/no_results_widget.dart';

import '../bloc/leaderboard/leader_board_data_state.dart';
import '../bloc/leaderboard/leader_board_event.dart';

class CustomTableWidget extends StatelessWidget {
  const CustomTableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    loadMore(BuildContext context, {required String searchTerm}) async {
      context.read<LeaderBoardBloc>().add(AppendLazyLoaderDataEvent(searchTerm: searchTerm));
    }

    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
      builder: (context, state) {
        if (state.leaderBoardDataStatus?.isLoading ?? false) {
          return const Align(
            alignment: Alignment.center,
            child: SizedBox(height: 30, width: 30, child: Center(child: SmallCircularLoader())),
          );
        }

        if (state.leaderBoardDataStatus?.isError ?? false) {
          return SizedBox(height: 100, child: Center(child: Text(state.errorMsg ?? "Error loading data")));
        }

        if (state.leaderBoardDataStatus?.isSuccess ?? false) {
          if (state.children == null || state.children!.isEmpty) {
            return const Center(child: NoResultsWidget());
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Row - fixed
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: CustomTableHeaderItem(title: "Rank")),
                    Gap(16),
                    Expanded(flex: 6, child: CustomTableHeaderItem(title: "Full Name")),
                    Gap(16),
                    Expanded(flex: 4, child: CustomTableHeaderItem(title: "Target Achieved")),
                    Gap(16),
                    Expanded(flex: 4, child: CustomTableHeaderItem(title: "Reward*")),
                    Gap(16),
                    Expanded(flex: 6, child: CustomTableHeaderItem(title: "Location")),
                    Gap(16),
                    Expanded(flex: 5, child: CustomTableHeaderItem(title: "Reports To")),
                    Gap(16),
                    Expanded(flex: 2, child: CustomTableHeaderItem(title: "")),
                  ],
                ),
              ),

              // Scrollable Column of rows
              SizedBox(
                height: 66.h - 20,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Column(
                        children: List.generate(state.children!.length, (index) {
                          return Column(
                            children: [
                              CustomTableItemWidget(
                                allIndiaRank: state.children![index].allIndiaRank,
                                children: state.children![index].children,
                              ),
                              const SizedBox(height: 10.0), // Separator
                            ],
                          );
                        }),
                      ),
                      BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
                        if (state.leaderBoardDataStatus!.isSuccess) {
                          if ((state.leaderBoardEntity?.totalCount ?? 0) > 10) {
                            return Container(
                              width: 100.w,
                              height: 86,
                              padding: const EdgeInsets.only(top: 16, bottom: 16),
                              alignment: Alignment.center,
                              child: state.isLazyLoading ?? false
                                  ? const SmallCircularLoader()
                                  : InkWell(
                                      onTap: () => loadMore(context, searchTerm: state.searchItem ?? ""),
                                      child: Text(
                                        "View more",
                                        style: TextStyleWrapper.textStyle600(color: ColorWrapper.primaryColor),
                                      ),
                                    ),
                            );
                          }
                        }
                        return Container();
                      })
                    ],
                  ),
                ),
              ),
            ],
          );
        }
        return Container();
      },
    );
  }
}
