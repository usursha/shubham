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

class CityFilterWidget extends StatelessWidget {
  TextEditingController cityController;
  CityFilterWidget({super.key, required this.cityController});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeaderBoardBloc, LeaderBoardState>(builder: (context, state) {
      if (state.cityStatus!.isLoading) {
        return const SizedBox(height: 300, child: Center(child: SmallCircularLoader()));
      }
      return SizedBox(
        width: 200,
        height: 500,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: SearchBarWrapper(
                  enableSearchIcon: true,
                  enableCancelButton: true,
                  inputFormatters: [AlphabetSpaceInputFormatter()],
                  controller: cityController,
                  hintText: "Search",
                  onChange: (searchTerm) {
                    context.read<LeaderBoardBloc>().add(CitySearchOnChangeEvent(searchTerm: searchTerm));
                  }),
            ),
            const SizedBox(
              height: 8,
            ),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    if (cityController.text.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Flexible(
                              child: CheckBoxWrapper(
                                  title: "All Cities",
                                  value: state.selectedCityFilter == null ? true : state.selectedCityFilter!.isEmpty,
                                  onChanged: (value) {
                                    context.read<LeaderBoardBloc>().add(CityFilterChangeEvent(selectedCity: []));
                                    // context.read<LeaderBoardBloc>().add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.state));
                                  }),
                            ),
                            Text(
                              state.loadFilterDataEntity!.cityList!
                                  .fold<double>(0, (sum, item) => sum + num.tryParse(item.count!)!)
                                  .toString(),
                              style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    Column(
                      children: state.cityFilter!.map((item) {
                        return Row(
                          children: [
                            Flexible(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CheckBoxWrapper(
                                    title: item.name ?? "",
                                    value: state.selectedCityFilter == null
                                        ? false
                                        : state.selectedCityFilter!.where((val) => val.name == item.name).isNotEmpty,
                                    onChanged: (value) {
                                      List<CityListElement> cityList = state.selectedCityFilter ?? [];
                                      if (value!) {
                                        cityList.add(item);
                                      } else {
                                        cityList.removeWhere((user) => user.name == item.name);
                                      }
                                      print(
                                          "Previous SelectedCity ${state.previousCityFilter == null ? 0 : state.previousCityFilter!.length}");
                                      print(
                                          "SelectedCity ${state.selectedCityFilter == null ? 0 : state.selectedCityFilter!.length}");

                                      context
                                          .read<LeaderBoardBloc>()
                                          .add(CityFilterChangeEvent(selectedCity: cityList));

                                      // context.read<LeaderBoardBloc>().add(LoadFilterDataEvent(leaderboardFilterEnum: LeaderboardFilterEnum.city));
                                    }),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: Text(
                                item.count.toString(),
                                style:
                                    TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                              ),
                            ),
                          ],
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
