import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/seperate_date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/loader_wrapper/loader_wrapper.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/multi_select_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/sort_by_widget.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/selected_filter_model.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/presentation/bloc/temp_mapping_bloc/temp_mapping_bloc_bloc.dart';

class ExpiringTempMappingFilterDialog extends StatefulWidget {
  const ExpiringTempMappingFilterDialog({
    super.key,
    this.filter,
    required this.isUpcoming,
  });

  final SelectedFilterModel? filter;
  final bool isUpcoming;

  @override
  State<ExpiringTempMappingFilterDialog> createState() => _ExpiringTempMappingFilterDialogState();
}

class _ExpiringTempMappingFilterDialogState extends State<ExpiringTempMappingFilterDialog> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);
  late SelectedFilterModel currentFilters;

  @override
  initState() {
    currentFilters = SelectedFilterModel(
      selectedLeaveDateRange: widget.filter?.selectedLeaveDateRange ?? 0,
      selectedCity: List<String>.from(widget.filter?.selectedCity ?? []),
      selectedArea: List<String>.from(widget.filter?.selectedArea ?? []),
      startDate: widget.filter?.startDate,
      endDate: widget.filter?.endDate,
    );
    // log('widget filter area: ${context.read<TempMappingBloc>().state.selectedFilterModel?.selectedArea.length}');
    // log('widget filter city: ${context.read<TempMappingBloc>().state.selectedFilterModel?.selectedCity.length}');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
        label: "Leave Date Range",
        widget: SelectedLeaveWidget(
          selectedSortId: currentFilters.selectedLeaveDateRange,
          onTap: (val) {
            setState(() {
              currentFilters.selectedLeaveDateRange = val;
              currentFilters.startDate = null;
              currentFilters.endDate = null;
            });
          },
          onDatesSelected: (start, end) {
            setState(() {
              currentFilters.startDate = start;
              currentFilters.endDate = end;
            });
          },
          startDate: currentFilters.startDate,
          endDate: currentFilters.endDate,
        ),
      ),
      FilterModel(
          label: "City",
          count: currentFilters.selectedCity.length,
          widget: CityWidget(
            selectedCityList: currentFilters.selectedCity,
            onChanged: (String bankLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!currentFilters.selectedCity.contains(bankLabel)) {
                    currentFilters.selectedCity.add(bankLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  currentFilters.selectedCity.remove(bankLabel);
                }
              });
            },
          )),
      FilterModel(
          label: "Area",
          count: currentFilters.selectedArea.length,
          widget: AreaWidget(
            selectedAreaList: currentFilters.selectedArea,
            onChanged: (String gradeLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!currentFilters.selectedArea.contains(gradeLabel)) {
                    currentFilters.selectedArea.add(gradeLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  currentFilters.selectedArea.remove(gradeLabel);
                }
              });
            },
          )),
    ];

    return ValueListenableBuilder(
        valueListenable: selectedFilterTab,
        builder: (context, value, child) {
          return FilterCardWidget(
            filterAppliedCount: currentFilters.appliedFilterCount,
            isSelectDisabled: false,
            selectedFilterTab: selectedFilterTab.value,
            onFilterTap: (value) {
              if (selectedFilterTab.value != value) {
                selectedFilterTab.value = value;
              }
            },
            widgets: widgets,
            onSelectTap: () {
              context.read<TempMappingBloc>().add(ApplyFilterEvent(filters: currentFilters, isUpcomming: widget.isUpcoming));
              log('widget filter area : ${currentFilters.selectedArea.length}');
              log('widget filter city : ${currentFilters.selectedCity.length}');
              Navigator.of(context).pop();
            },
            onClearTap: () {
              setState(() {
                currentFilters = SelectedFilterModel(selectedLeaveDateRange: 0, selectedCity: [], selectedArea: []);
                selectedFilterTab.value = 0;
                // context.read<TempMappingBloc>().add(ApplyFilterEvent(filters: currentFilters));
              });
            },
          );
        });
  }
}

class CityWidget extends StatelessWidget {
  final List<String> selectedCityList;
  final void Function(String label, bool isChecked) onChanged;
  const CityWidget({super.key, required this.selectedCityList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TempMappingBloc, TempMappingState>(
        buildWhen: (current, previous) => current.filtersStatus != previous.filtersStatus,
        builder: (context, state) {
          if (state.filtersStatus == BlocStatus.success) {
            return MultiSelectWidget(
              checkboxDataList: state.filterEntity!.filtersModel.cityFilters
                  .map((e) => CheckboxData2(isChecked: selectedCityList.contains(e.name), label: e.name, count: e.count))
                  .toList(),
              onChanged: onChanged,
            );
          } else {
            return LoaderWrapper.circularLoader();
          }
        });
  }
}

class AreaWidget extends StatelessWidget {
  final List<String> selectedAreaList;
  final void Function(String label, bool isChecked) onChanged;
  const AreaWidget({super.key, required this.selectedAreaList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TempMappingBloc, TempMappingState>(
      buildWhen: (current, previous) => current.filtersStatus != previous.filtersStatus,
      builder: (context, state) {
        log(state.filtersStatus.toString(), name: 'filterStatus');
        if (state.filtersStatus == BlocStatus.success) {
          return MultiSelectWidget(
            checkboxDataList: state.filterEntity!.filtersModel.areaFilters
                .map((e) => CheckboxData2(isChecked: selectedAreaList.contains(e.name), label: e.name, count: e.count))
                .toList(),
            onChanged: onChanged,
          );
        } else if (state.filtersStatus == BlocStatus.error) {
          return const Center(
            child: Text('error'),
          );
        } else {
          return LoaderWrapper.circularLoader();
        }
      },
    );
  }
}

class SelectedLeaveWidget extends StatelessWidget {
  final int selectedSortId;
  final dynamic Function(dynamic) onTap;
  final dynamic Function(DateTime?, DateTime?) onDatesSelected;
  final DateTime? startDate;
  final DateTime? endDate;

  const SelectedLeaveWidget({
    super.key,
    required this.selectedSortId,
    required this.onTap,
    required this.onDatesSelected,
    this.startDate,
    this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TempMappingBloc, TempMappingState>(
      buildWhen: (current, previous) => current.filtersStatus != previous.filtersStatus,
      builder: (context, state) {
        if (state.filtersStatus == BlocStatus.success) {
          return Column(
            children: [
              SortByWidget(
                sortingDataList: state.filterEntity!.filtersModel.leaveDateRangeFilters
                    .asMap()
                    .entries
                    .map((entry) => SortingData(
                          sortId: entry.key, // index
                          filterData: entry.value.name,
                        ))
                    .toList(),
                selectedSortId: selectedSortId,
                onTap: (val) {
                  onTap(val);
                },
              ),
              RadioButtonWrapper(
                title: 'Date Range',
                value: state.filterEntity!.filtersModel.leaveDateRangeFilters.length,
                groupValue: selectedSortId,
                onTap: (val) {
                  onTap(val);
                },
              ),
              if (selectedSortId == state.filterEntity!.filtersModel.leaveDateRangeFilters.length)
                SeparateDateRangePickerWrapper(
                  onChange: onDatesSelected,
                  minDate: DateTime(2020),
                  maxDate: DateTime(2030),
                  startLabel: 'Start Date',
                  endLabel: 'End Date',
                  enablePastDate: true,
                  initialStartDate: startDate,
                  initialEndDate: endDate,
                  boxWidth: 200, // optional, width of each date box
                ),
            ],
          );
        } else {
          return LoaderWrapper.circularLoader();
        }
      },
    );
  }
}
