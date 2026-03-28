import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/range_slider_wrapper.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/start_end_textfields.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/sort_by_widget.dart';
import 'package:ops360/app/feature/my_scorecard/domain/entities/filter_vars.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_filter/team_lb_filter_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_list/team_lblist_bloc.dart';

class TeamLbFilterDialogWidget extends StatelessWidget {
  final FilterVars filterVarsTemp;
  TeamLbFilterDialogWidget({super.key, required this.filterVarsTemp});

  final ValueNotifier<bool> isValid = ValueNotifier(true);
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
          label: "Sort By",
          widget: TeamLBSortByWidget(
            selectedSortId: filterVarsTemp.selectedSortId,
            onTap: (val) {
              filterVarsTemp.selectedSortId.value = val;
            },
          )),
      FilterModel(
          label: "Target Achieved",
          widget: TeamLBTargetAchievedWidget(
            currentRangeValues: filterVarsTemp.selectedRangeValues,
            onChanged: (RangeValues range) {
              updateFilterCount(context);
            },
          )),
    ];

    return ValueListenableBuilder(
        valueListenable: selectedFilterTab,
        builder: (context, value, child) {
          return Form(
            key: formKey,
            onChanged: () {
              isValid.value = formKey.currentState?.validate() ?? false;
            },
            child: ValueListenableBuilder(
                valueListenable: isValid,
                builder: (context, isValidValue, child) {
                  return ValueListenableBuilder(
                      valueListenable: filterVarsTemp.selectedFilterCount,
                      builder: (context, selectedFilterCountValue, child) {
                        return FilterCardWidget(
                          filterAppliedCount: selectedFilterCountValue,
                          isSelectDisabled: !isValidValue,
                          selectedFilterTab: selectedFilterTab.value,
                          onFilterTap: (value) {
                            if (selectedFilterTab.value != value && isValidValue) {
                              selectedFilterTab.value = value;
                            }
                          },
                          widgets: widgets,
                          onSelectTap: () {
                            if (isValidValue) {
                              context.read<TeamLBListBloc>().filterVars = filterVarsTemp.copyWith();
                              context.read<TeamLBListBloc>().add(const GetTeamLBListEvent());
                              Navigator.of(context).pop();
                            }
                          },
                          onClearTap: () {
                            var filterData = context.read<TeamLbFilterBloc>().state.teamLBFilter;
                            var min = filterData!.targetRange.minAchieved.toDouble();
                            var max = filterData.targetRange.maxAchieved.toDouble();

                            var bloc = context.read<TeamLbFilterBloc>();

                            filterVarsTemp.selectedRangeValues.value = RangeValues(min, max);
                            filterVarsTemp.selectedSortId.value = filterData.sortFilterData.first.sortId.toInt();
                            filterVarsTemp.selectedFilterCount.value = 0;
                            bloc.state.startController.text = min.toStringAsFixed(0);
                            bloc.state.endController.text = max.toStringAsFixed(0);

                            selectedFilterTab.value = 0;
                          },
                        );
                      });
                }),
          );
        });
  }

  void updateFilterCount(BuildContext context) {
    var filterData = context.read<TeamLbFilterBloc>().state.teamLBFilter;
    var min = filterData!.targetRange.minAchieved.toDouble();
    var max = filterData.targetRange.maxAchieved.toDouble();

    var rangeValues = filterVarsTemp.selectedRangeValues.value;
    filterVarsTemp.selectedFilterCount.value = rangeValues.start > min || rangeValues.end < max ? 1 : 0;
  }
}

class TeamLBTargetAchievedWidget extends StatelessWidget {
  final ValueNotifier<RangeValues> currentRangeValues;
  final void Function(RangeValues) onChanged;

  const TeamLBTargetAchievedWidget({super.key, required this.currentRangeValues, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<TeamLbFilterBloc, TeamLBFilterState>(
      onSuccess: (context, state) {
        var min = state.teamLBFilter!.targetRange.minAchieved.toDouble();
        var max = state.teamLBFilter!.targetRange.maxAchieved.toDouble();
        state.startController.text = currentRangeValues.value.start.toStringAsFixed(0);
        state.endController.text = currentRangeValues.value.end.toStringAsFixed(0);

        return Column(
          children: [
            ValueListenableBuilder(
                valueListenable: currentRangeValues,
                builder: (context, value, child) {
                  return RangeSliderWrapper(
                    label: "Range",
                    rangeValue: value,
                    onChanged: (RangeValues val) {
                      currentRangeValues.value = val;
                      state.startController.text = val.start.toStringAsFixed(0);
                      state.endController.text = val.end.toStringAsFixed(0);
                      onChanged.call(val);
                    },
                  );
                }),
            StartEndTextFieldsWrapper(
              maxLength: 3,
              rangeValues: currentRangeValues.value,
              startInitialValue: min,
              endInitialValue: max,
              onChanged: ({double? start, double? end}) {
                currentRangeValues.value =
                    RangeValues(start ?? currentRangeValues.value.start, end ?? currentRangeValues.value.end);
              },
              startController: state.startController,
              endController: state.endController,
              isValidValue: (bool val) {},
            ),
          ],
        );
      },
    );
  }
}

class TeamLBSortByWidget extends StatelessWidget {
  final ValueNotifier<int> selectedSortId;
  final dynamic Function(dynamic) onTap;
  const TeamLBSortByWidget({super.key, required this.selectedSortId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<TeamLbFilterBloc, TeamLBFilterState>(
      onSuccess: (context, state) {
        return ValueListenableBuilder(
            valueListenable: selectedSortId,
            builder: (context, value, child) {
              return SortByWidget(
                sortingDataList: state.teamLBFilter!.sortFilterData,
                selectedSortId: selectedSortId.value,
                onTap: onTap,
              );
            });
      },
    );
  }
}
