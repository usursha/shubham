
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_event.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/checkbox_wrapper/checkbox_wrapper.dart';

class ZoneFilterWidget extends StatelessWidget {
  ZoneFilterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
        builder: (context, state) {
        List<ZoneDataList> list = state.loadFilterDataEntity!.zoneDataList;
        return SizedBox(
          width: 100.w - (32 + 120),
          child: SingleChildScrollView(
            child: Column(
              children: [

               Container(
                 height: 5.h,
                 padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Row(
                      children: [
                        Flexible(
                          child: CheckBoxWrapper(
                              title: "All Zones", 
                              value: state.selectedZoneFilter == null ? true : state.selectedZoneFilter!.isEmpty,
                              onChanged: (value)
                              {
                                context.read<LeaderBoardBloc>().add(ZoneFilterChangeEvent(action: false,value: null));
                              }
                          ),
                        ),

                        Text(
                          state.loadFilterDataEntity!.zoneDataList.fold(0, (sum, item) => sum + item.userCount!).toString(),
                          style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary,fontSize: 15.sp),
                          maxLines: 1,
                        ),
                      ],
                    ),
                  ),
                SizedBox(
                  width: 100.w - (32 + 120),
                  height: 60.h,
                  child: ListView.builder(
                    itemCount: list.length, // Total number of items
                    itemBuilder: (context, index) {
                      return Container(
                        height: 5.h,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          children: [
                            Flexible(
                              child: CheckBoxWrapper(
                                  title: list[index].zoneData ?? "",
                                  value: state.selectedZoneFilter == null ? false : state.selectedZoneFilter!.where((val) => val.id == list[index].id).isNotEmpty,
                                  onChanged: (value)
                                  {
                                    context.read<LeaderBoardBloc>().add(ZoneFilterChangeEvent(action: value!,value: list[index]));
                                  }
                              ),
                            ),

                            Text(
                              list[index].userCount.toString(),
                              style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary,fontSize: 15.sp),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}
