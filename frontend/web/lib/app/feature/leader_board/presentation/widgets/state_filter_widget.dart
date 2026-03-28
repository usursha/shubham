import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/checkbox_wrapper/checkbox_wrapper.dart';
import 'package:flutter_framework/app/feature/search_bar_wrapper/search_bar_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/leader_board/data/models/filter_data_response.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../../../../core/common/input_formatters.dart';
import '../bloc/leaderboard/leader_board_bloc.dart';
import '../bloc/leaderboard/leader_board_data_state.dart';
import '../bloc/leaderboard/leader_board_event.dart';
import 'leader_board_filter_enum.dart';

class StateFilterWidget extends StatelessWidget {
  TextEditingController stateController;
  StateFilterWidget({super.key, required this.stateController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
      if (state.stateStatus!.isLoading) {
        return const SizedBox(height: 300, child: Center(child: SmallCircularLoader()));
      }
      List<CityListElement> list = state.stateFilter ?? [];
      return SizedBox(
        width: 200,
        height: 500,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SizedBox(
                height: 40,
                child: SearchBarWrapper(
                    enableSearchIcon: true,
                    controller: stateController,
                    inputFormatters: [AlphabetSpaceInputFormatter()],
                    hintText: "Search",
                    onChange: (searchTerm) {
                      context.read<LeaderBoardBloc>().add(StateSearchOnChangeEvent(searchTerm: searchTerm));
                    }),
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    if (stateController.text.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Flexible(
                              child: CheckBoxWrapper(
                                  title: "All States",
                                  value: state.selectedStateFilter == null ? true : state.selectedStateFilter!.isEmpty,
                                  onChanged: (value) {
                                    context
                                        .read<LeaderBoardBloc>()
                                        .add(StateFilterChangeEvent(selectedStates: const []));

                                    // context.read<LeaderBoardBloc>().add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.state));
                                  }),
                            ),
                            Text(
                              state.loadFilterDataEntity!.stateList!
                                  .fold<double>(0, (sum, item) => sum + num.tryParse(item.count!)!)
                                  .toString(),
                              style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    Column(
                      children: list.map((item) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Flexible(
                                child: CheckBoxWrapper(
                                    title: item.name ?? "",
                                    value: state.selectedStateFilter == null
                                        ? false
                                        : state.selectedStateFilter!.where((val) => val.name == item.name).isNotEmpty,
                                    onChanged: (value) {
                                      List<CityListElement> stateList = state.selectedStateFilter ?? [];
                                      if (value!) {
                                        stateList.add(item);
                                      } else {
                                        stateList.removeWhere((user) => user.name == item.name);
                                      }
                                      context
                                          .read<LeaderBoardBloc>()
                                          .add(StateFilterChangeEvent(selectedStates: stateList));

                                      context
                                          .read<LeaderBoardBloc>()
                                          .add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.state));
                                    }),
                              ),
                              Text(
                                item.count.toString(),
                                style:
                                    TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}
