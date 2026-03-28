import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/checkbox_wrapper/checkbox_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

import '../../../../../Common_Widgets/loaders.dart';
import '../../data/models/filter_data_response.dart';
import '../bloc/leaderboard/leader_board_bloc.dart';
import '../bloc/leaderboard/leader_board_data_state.dart';
import '../bloc/leaderboard/leader_board_event.dart';
import 'leader_board_filter_enum.dart';

class ZoneFilterWidget extends StatelessWidget {
  ZoneFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
      if (state.status!.isLoading) {
        return const SizedBox(height: 300, child: Center(child: SmallCircularLoader()));
      }
      List<CityListElement>? list = state.loadFilterDataEntity!.zoneList;
      return SizedBox(
        width: 200,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Flexible(
                      child: CheckBoxWrapper(
                          title: "All Zones",
                          value: state.selectedZoneFilter == null ? true : state.selectedZoneFilter!.isEmpty,
                          onChanged: (value) {
                            context.read<LeaderBoardBloc>().add(ZoneFilterChangeEvent(selectedZones: []));

                            //  context.read<LeaderBoardBloc>().add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.state));
                          }),
                    ),
                    Text(
                      state.loadFilterDataEntity!.zoneList!
                          .fold<double>(0, (sum, item) => sum + num.tryParse(item.count!)!)
                          .toString(),
                      style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                    ),
                  ],
                ),
              ),
              Column(
                children: list!.map((item) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Flexible(
                          child: CheckBoxWrapper(
                              title: item.name! ?? "",
                              value: state.selectedZoneFilter == null
                                  ? false
                                  : state.selectedZoneFilter!.where((val) => val.name == item.name).isNotEmpty,
                              onChanged: (value) {
                                List<CityListElement> zoneList = state.selectedZoneFilter ?? [];
                                if (value!) {
                                  zoneList.add(item);
                                } else {
                                  zoneList.removeWhere((user) => user.name == item.name);
                                }
                                context.read<LeaderBoardBloc>().add(ZoneFilterChangeEvent(selectedZones: zoneList));
                                // context.read<LeaderBoardBloc>().add(FilterCountEvent());
                                context
                                    .read<LeaderBoardBloc>()
                                    .add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.zone));
                              }),
                        ),
                        Text(
                          item.count.toString(),
                          style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      );
    });
  }
}
