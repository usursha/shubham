import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/range_slider_wrapper.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/start_end_textfields.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/sort_by_widget.dart';
import 'package:ops360/app/feature/my_scorecard/domain/entities/filter_vars.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_filter/scorecard_filter_bloc.dart';
import 'package:ops360/app/feature/my_scorecard/presentation/bloc/scorecard_list/scorecard_list_bloc.dart';
import 'package:ops360/app/feature/team_leaderboard/presentation/bloc/team_lb_filter/team_lb_filter_bloc.dart';

class ScorecardFilterWidget extends StatelessWidget {
  final FilterVars filterVarsTemp;
  ScorecardFilterWidget({super.key, required this.filterVarsTemp});

  final ValueNotifier<bool> isValid = ValueNotifier(true);
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);
  final formKey = GlobalKey<FormState>();

  void updateFilterCount(BuildContext context) {
    var filterData = context.read<ScorecardFilterBloc>().state.scoreCardFilter;
    var min = filterData!.minMaxValues.minAchieved.toDouble();
    var max = filterData.minMaxValues.maxAchieved.toDouble();

    var rangeValues = filterVarsTemp.selectedRangeValues.value;
    filterVarsTemp.selectedFilterCount.value = rangeValues.start > min || rangeValues.end < max ? 1 : 0;
  }

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
        label: "Sort By",
        widget: ScorecardSortByWidget(
          selectedSortId: filterVarsTemp.selectedSortId,
          onTap: (val) {
            filterVarsTemp.selectedSortId.value = val;
          },
        )
      ),
      FilterModel(
        label: "Target Achieved",
        widget: ScorecardTargetAchievedWidget(
          currentRangeValues: filterVarsTemp.selectedRangeValues,
          isValid: (bool val) {},
          onChanged: (RangeValues range) {
            updateFilterCount(context);
            // filterVarsTemp.selectedRangeValues.value = range;
          },
        )
      ),
    ];

    return ValueListenableBuilder(
        valueListenable: selectedFilterTab,
        builder: (context, value, child) {
          return Form(
            key: formKey,
            onChanged: () {
              var hasError = formKey.currentState?.validateGranularly().any((e) => e.hasError);
              print("Has Error =  $hasError ");
              isValid.value = formKey.currentState?.validate() ?? false;
              print("Is valid ${isValid.value}");
            },
            child: ValueListenableBuilder(
                valueListenable: isValid,
                builder: (context, isValidValue, child) {
                  return ValueListenableBuilder(
                      valueListenable: filterVarsTemp.selectedFilterCount,
                      builder: (context, selectedFilterCountValue, child) {
                        return FilterCardWidget(
                          filterAppliedCount: selectedFilterCountValue,
                          selectedFilterTab: selectedFilterTab.value,
                          isSelectDisabled: !isValidValue,
                          onFilterTap: (value) {
                            if (selectedFilterTab.value != value && isValidValue) {
                              selectedFilterTab.value = value;
                            }
                          },
                          widgets: widgets,
                          onSelectTap: () {
                            if (isValidValue) {
                              context.read<ScorecardListBloc>().filterVars = filterVarsTemp.copyWith();
                              context.read<ScorecardListBloc>().add(const GetListEvent());
                              Navigator.of(context).pop();
                            }
                          },
                          onClearTap: () {
                            var filterData = context.read<ScorecardFilterBloc>().state.scoreCardFilter;
                            var min = filterData!.minMaxValues.minAchieved.toDouble();
                            var max = filterData.minMaxValues.maxAchieved.toDouble();

                            var bloc = context.read<ScorecardFilterBloc>();

                            filterVarsTemp.selectedRangeValues.value = RangeValues(min, max);
                            filterVarsTemp.selectedSortId.value = filterData.sortingData.first.sortId.toInt();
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
}

class ScorecardTargetAchievedWidget extends StatelessWidget {
  final ValueNotifier<RangeValues> currentRangeValues;
  final void Function(RangeValues) onChanged;
  final void Function(bool) isValid;

  ScorecardTargetAchievedWidget(
      {super.key, required this.currentRangeValues, required this.onChanged, required this.isValid});

  final startController = TextEditingController();
  final endController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<ScorecardFilterBloc, ScorecardFilterState>(
      onSuccess: (context, state) {
        var min = state.scoreCardFilter!.minMaxValues.minAchieved.toDouble();
        var max = state.scoreCardFilter!.minMaxValues.maxAchieved.toDouble();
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

class ScorecardSortByWidget extends StatelessWidget {
  final ValueNotifier<int> selectedSortId;
  final dynamic Function(dynamic) onTap;
  const ScorecardSortByWidget({super.key, required this.selectedSortId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScorecardFilterBloc, ScorecardFilterState>(
      builder: (context, state) {
        return ValueListenableBuilder(
            valueListenable: selectedSortId,
            builder: (context, value, child) {
              return SortByWidget(
                sortingDataList: state.scoreCardFilter!.sortingData,
                selectedSortId: selectedSortId.value,
                onTap: onTap,
              );
            });
      },
    );
  }
}
