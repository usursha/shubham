import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_event.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_state.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/widgets/city_filter_widget.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/widgets/sort_filter_widget.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/widgets/state_filter_widget.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/widgets/zone_filter_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/button_wrapper/button_wrapper.dart';
import 'package:flutter_framework/app/feature/button_wrapper/outline_button_wrapper.dart';

class LeaderboardFilterWidget extends StatelessWidget {
  LeaderboardFilterWidget({super.key});

  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    List<Widget> filterBody = [
      SortFilterWidget(),
      ZoneFilterWidget(),
      StateFilterWidget(stateController: stateController,),
      CityFilterWidget(cityController: cityController,),
    ];

    return SizedBox(
      child: BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
          builder: (context, state) {

           return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 12,),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 16),
                    child: Text(
                      "Filter",
                      style: TextStyleWrapper.textStyle600(color: ColorWrapper.controlTextColor,fontSize: 17.sp),
                    ),
                  ),

                  Divider(color: ColorWrapper.borderDefault,height: 1,),

                  Expanded(
                      child: BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                          builder: (context, state) {
                            // if(state.filterStatus.isLoading)
                            // {
                            //   return const SizedBox(height: 100,child: Center(child: SmallCircularLoader()));
                            // }

                            if(state.filterStatus.isError)
                            {
                              return Container(
                                  padding: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                                  height: 200,child: Center(child: Text(state.errorMsg,maxLines: 10,)));
                            }

                              List<String> tabList = ['Sort','Zone','State','City'];
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.all(Radius.circular(4))
                                ),
                                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 120,
                                      child: ListView.builder(
                                        itemCount: tabList.length, // Total number of items
                                        itemBuilder: (context, index) {
                                          int tabSelectedCount = 0;
                                          if(index == 1)
                                          { 
                                            tabSelectedCount = state.selectedZoneFilter == null ? 0 : state.selectedZoneFilter!.length;
                                          }else if(index == 2)
                                          {
                                            tabSelectedCount = state.selectedStateFilter == null ? 0 : state.selectedStateFilter!.length;
                                          }else if(index == 3)
                                          {
                                            tabSelectedCount = state.selectedCityFilter == null ? 0 : state.selectedCityFilter!.length;
                                          }
                                          return InkWell(
                                            onTap: ()
                                            {
                                              context.read<LeaderBoardBloc>().add(FilterTabChangeEvent(selectedFilterIndex: index));
                                            },
                                            child: Container(
                                              width: 120,
                                              height: 6.h,
                                              padding: EdgeInsets.symmetric(horizontal: 8),
                                              decoration: BoxDecoration(
                                                  color: state.selectedFilterIndex == index ? Color(0xFFEFEFEF) : Color(0xFFFAFAFA),
                                                  border: Border(
                                                      bottom: BorderSide(
                                                          color: index == tabList.length-1 ? ColorWrapper.whiteColor : ColorWrapper.borderDefault
                                                      )
                                                  ),
                                                  borderRadius: BorderRadius.only(
                                                    topRight: index == 0 ? Radius.circular(4) : Radius.circular(0),
                                                    topLeft: index == 0 ? Radius.circular(4) : Radius.circular(0),
                                                    bottomLeft: index == 3 ? Radius.circular(4) : Radius.circular(0),
                                                    bottomRight: index == 3 ? Radius.circular(4) : Radius.circular(0),
                                                  )
                                              ),
                                              alignment: Alignment.centerLeft,
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    tabList[index],
                                                    style: TextStyleWrapper.textStyle600(color: state.selectedFilterIndex == index ? ColorWrapper.controlTextColor : ColorWrapper.unSelectedControlColor,fontSize: 15.sp),
                                                  ),
                                                  const SizedBox(width: 8,),
                                                  if(tabSelectedCount != 0)
                                                    Text(
                                                      "$tabSelectedCount",
                                                      style: TextStyleWrapper.textStyle600(color: state.selectedFilterIndex == index ? ColorWrapper.controlTextColor : ColorWrapper.unSelectedControlColor,fontSize: 15.sp),
                                                    ),
                                                ],
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),

                                    SizedBox(
                                      width: 100.w - (32 + 120),
                                      child: SizedBox(
                                          child: filterBody[state.selectedFilterIndex]
                                      ),
                                    ),
                                  ],
                                ),
                              );

                          }
                      ),
                  ),

                  BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                      builder: (context, state) {
                        if(state.isStateSearchError && state.filterStatus.isSuccess)
                        {
                          return Container(
                            width: 100.w,
                            margin: EdgeInsets.only(bottom: 8,left: 16,right: 16),
                            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 11),
                            decoration: BoxDecoration(
                                color: Color(0xFFFEF2F2),
                                borderRadius: BorderRadius.all(Radius.circular(4))
                            ),
                            child: Text(
                              "If the result is not visible, please check your selected Zone.",
                              maxLines: 5,
                              style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerDanger,fontSize: 15.sp),
                            ),
                          );
                        }
                        if(state.isCitySearchError && state.filterStatus.isSuccess)
                        {
                          return Container(
                            width: 100.w,
                            margin: EdgeInsets.only(bottom: 8,left: 16,right: 16),
                            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 11),
                            decoration: BoxDecoration(
                                color: Color(0xFFFEF2F2),
                                borderRadius: BorderRadius.all(Radius.circular(4))
                            ),
                            child: Text(
                              "If the result is not visible, please check your selected Zone & State.",
                              maxLines: 5,
                              style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerDanger,fontSize: 15.sp),
                            ),
                          );
                        }
                        return const SizedBox();
                    }
                  ),
                  BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
                    builder: (context, state) {
                        int count = 0;
                        if(state.selectedZoneFilter != null && state.selectedZoneFilter!.isNotEmpty)
                        {
                          count++;
                        }
                        if(state.selectedStateFilter != null && state.selectedStateFilter!.isNotEmpty)
                        {
                          count++;
                        }
                        if(state.selectedCityFilter != null && state.selectedCityFilter!.isNotEmpty)
                        {
                          count++;
                        }
                        return count > 0 ? Container(
                          width: 100.w,
                          margin: EdgeInsets.symmetric(horizontal: 16),
                          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 4),
                          decoration: BoxDecoration(
                              color: Color(0xFFDAF2FF),
                              borderRadius: BorderRadius.all(Radius.circular(4))
                          ),
                          child: Text(
                            "$count Filter Applied",
                            style: TextStyleWrapper.textStyle600(color: Color(0xFF1FB1FF),fontSize: 16.sp),
                          ),
                        ) : const SizedBox();
                    }
                  ),

                  const SizedBox(height: 8,),
                  Divider(color: ColorWrapper.borderDefault,height: 1,),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        OutlineButtonWrapper(
                          width: 50.w - 24,
                            text: "Clear",
                            onTap: ()
                            {
                              context.read<LeaderBoardBloc>().add(ClearFilterEvent());
                              // Navigator.pop(context);
                            }
                        ),
                        ButtonWrapper(
                            width: 50.w - 24,
                            text: "Apply",
                            onTap: ()
                            {
                              context.read<LeaderBoardBloc>().add(StateSearchOnChangeEvent(searchTerm: ""));
                              context.read<LeaderBoardBloc>().add(CitySearchOnChangeEvent(searchTerm: ""));
                              context.read<LeaderBoardBloc>().add(ApplyFilterDataEvent());
                              Navigator.pop(context);
                            }
                        )
                      ],
                    ),
                  )
                ],
              );

        }
      ),
    );
  }
}
