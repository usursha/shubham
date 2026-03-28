import 'package:ceworkflow/app/core/no_leading_space_input_formatter.dart';
import 'package:ceworkflow/app/feature/leaderboard/data/models/load_filter_data_response_data.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_bloc.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_event.dart';
import 'package:ceworkflow/app/feature/leaderboard/presentation/bloc/leaderboard_state.dart';
import 'package:ceworkflow/app/view/shared/loaders.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/responsive/responsive_sizer/responsive_sizer.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/checkbox_wrapper/checkbox_wrapper.dart';
import 'package:flutter_framework/app/feature/search_bar_wrapper/search_bar_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class CityFilterWidget extends StatelessWidget {
  final TextEditingController cityController;
  CityFilterWidget({super.key, required this.cityController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(
        builder: (context, state) {
          if(state.cityStatus.isLoading)
          {
            return const SizedBox(height: 300,child: Center(child: SmallCircularLoader()));
          }
          return SizedBox(
            width: 100.w - (32 + 120),
            height: 500,
            child: Column(
              children: [

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: SearchBarWrapper(
                      enableSearchIcon: true,
                      enableCancelButton: true,
                      controller: cityController,
                      hintText: "Search",
                      inputFormatters: [
                        NoLeadingSpaceInputFormatter(),
                        FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9\- ]')),
                      ],
                      onChange: (searchTerm)
                      {
                        context.read<LeaderBoardBloc>().add(CitySearchOnChangeEvent(searchTerm: searchTerm));
                      }
                  ),
                ),
                const SizedBox(height: 8,),
                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        if(cityController.text.isEmpty)
                          Container(
                            height: 5.h,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Row(
                              children: [
                                Flexible(
                                  child: CheckBoxWrapper(
                                      title: "All Cities",
                                      value: state.selectedCityFilter == null ? true : state.selectedCityFilter!.isEmpty,
                                      onChanged: (value)
                                      {
                                        context.read<LeaderBoardBloc>().add(CityFilterChangeEvent(action: value!,value: null));
                                      }
                                  ),
                                ),

                                Text(
                                  state.cityFilter!.fold(0, (sum, item) => sum + item.userCount!).toString(),
                                  style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary,fontSize: 15.sp),
                                ),
                              ],
                            ),
                          ),

                        SizedBox(
                          width: 100.w - (32 + 120),
                          height: 60.h,
                          child: ListView.builder(
                            itemCount: state.cityFilter!.length, // Total number of items
                            itemBuilder: (context, index) {
                              return Container(
                                height: 5.h,
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Row(
                                  children: [
                                    Flexible(
                                      child: CheckBoxWrapper(
                                          title: state.cityFilter![index].cityData ?? "",
                                          value: state.selectedCityFilter == null ? false : state.selectedCityFilter!.where((val) => val.id == state.cityFilter![index].id).isNotEmpty,
                                          onChanged: (value)
                                          {
                                            context.read<LeaderBoardBloc>().add(CityFilterChangeEvent(action: value!,value: state.cityFilter![index]));
                                          }
                                      ),
                                    ),

                                    Text(
                                      state.cityFilter![index].userCount.toString(),
                                      style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary,fontSize: 15.sp),
                                      maxLines: 1,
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
                ),
              ],
            ),
          );
        }
    );
  }
}
