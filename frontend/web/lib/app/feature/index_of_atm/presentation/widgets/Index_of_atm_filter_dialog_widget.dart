import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/multi_select_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/sort_by_widget.dart';
import 'package:ops360/app/feature/index_of_atm/data/models/ioa_filter_vars.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm/index_of_atm_bloc.dart';


class IndexOfAtmFilterDialogWidget extends StatefulWidget {
  final IOAFilterVars filterVarsTemp;
  const IndexOfAtmFilterDialogWidget({super.key, required this.filterVarsTemp});

  @override
  State<IndexOfAtmFilterDialogWidget> createState() => _IndexOfAtmFilterDialogWidgetState();
}

class _IndexOfAtmFilterDialogWidgetState extends State<IndexOfAtmFilterDialogWidget> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
          label: "Sort",
          widget: IndexOfAtmSortWidget(
            selectedSortId: widget.filterVarsTemp.selectedSortId,
            onTap: (val) {
              setState(() {
                widget.filterVarsTemp.selectedSortId = val;
              });
            },
          )),
      FilterModel(
          label: "Bank",
          count: widget.filterVarsTemp.selectedBanks.length,
          widget: IndexOfAtmBankWidget(
            selectedBankList: widget.filterVarsTemp.selectedBanks,
            onChanged: (String bankLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!widget.filterVarsTemp.selectedBanks.contains(bankLabel)) {
                    widget.filterVarsTemp.selectedBanks.add(bankLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  widget.filterVarsTemp.selectedBanks.remove(bankLabel);
                }
              });
            },
          )),
      FilterModel(
          label: "Grade",
          count: widget.filterVarsTemp.selectedGrade.length,
          widget: IndexOfAtmGradeWidget(
            selectedGradeList: widget.filterVarsTemp.selectedGrade,
            onChanged: (String gradeLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!widget.filterVarsTemp.selectedGrade.contains(gradeLabel)) {
                    widget.filterVarsTemp.selectedGrade.add(gradeLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  widget.filterVarsTemp.selectedGrade.remove(gradeLabel);
                }
              });
            },
          )),
      FilterModel(
          label: "Status",
          count: widget.filterVarsTemp.selectedStatus.length,
          widget: IndexOfAtmStatusWidget(
            selectedStatusList: widget.filterVarsTemp.selectedStatus,
            onChanged: (String statusLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!widget.filterVarsTemp.selectedStatus.contains(statusLabel)) {
                    widget.filterVarsTemp.selectedStatus.add(statusLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  widget.filterVarsTemp.selectedStatus.remove(statusLabel);
                }
              });
            },
          )),
      FilterModel(
          label: "Uptime Status",
          count: widget.filterVarsTemp.selectedUptimeStatus.length,
          widget: IndexOfAtmUptimeStatusWidget(
            selectedUptimeStatusList: widget.filterVarsTemp.selectedUptimeStatus,
            onChanged: (String uptimeLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!widget.filterVarsTemp.selectedUptimeStatus.contains(uptimeLabel)) {
                    widget.filterVarsTemp.selectedUptimeStatus.add(uptimeLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  widget.filterVarsTemp.selectedUptimeStatus.remove(uptimeLabel);
                }
              });
            },
          )),
    ];

    return ValueListenableBuilder(
        valueListenable: selectedFilterTab,
        builder: (context, value, child) {
          return FilterCardWidget(
            filterAppliedCount: widget.filterVarsTemp.appliedFilterCount,
            isSelectDisabled: false,
            selectedFilterTab: selectedFilterTab.value,
            onFilterTap: (value) {
              if (selectedFilterTab.value != value) {
                selectedFilterTab.value = value;
              }
            },
            widgets: widgets,
            onSelectTap: () {
              context.read<IndexOfAtmBloc>().add(SelectFilterEvent(widget.filterVarsTemp.copyWith()));
              context.read<IndexOfAtmBloc>().add(const GetSearchDataEvent());
              context.read<IndexOfAtmBloc>().add(const GetIndexOfATMListEvent());

              Navigator.of(context).pop();
            },
            onClearTap: () {
              setState(() {
                widget.filterVarsTemp.clear();
                widget.filterVarsTemp.selectedSortId =
                    context.read<IndexOfAtmBloc>().state.filterModel!.sortIndexOfAtmFilters.first.sortId;
                selectedFilterTab.value = 0;
              });
            },
          );
        });
  }
}

class IndexOfAtmBankWidget extends StatelessWidget {
  final List<String> selectedBankList;
  final void Function(String label, bool isChecked) onChanged;
  IndexOfAtmBankWidget({super.key, required this.selectedBankList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfAtmBloc, IndexOfAtmState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filterModel!.bankIndexOfAtmFilters
              .map((e) => CheckboxData2(isChecked: selectedBankList.contains(e.bank), label: e.bank, count: e.atmCount))
              .toList(),
          onChanged: onChanged,
        );
      },
    );
  }
}

class IndexOfAtmGradeWidget extends StatelessWidget {
  final List<String> selectedGradeList;
  final void Function(String label, bool isChecked) onChanged;
  const IndexOfAtmGradeWidget({super.key, required this.selectedGradeList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfAtmBloc, IndexOfAtmState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filterModel!.gradeIndexOfAtmFilters
              .map((e) =>
                  CheckboxData2(isChecked: selectedGradeList.contains(e.grade), label: e.grade, count: e.atmCount))
              .toList(),
          onChanged: onChanged,
        );
      },
    );
  }
}

class IndexOfAtmStatusWidget extends StatelessWidget {
  final List<String> selectedStatusList;
  final void Function(String label, bool isChecked) onChanged;
  const IndexOfAtmStatusWidget({super.key, required this.selectedStatusList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfAtmBloc, IndexOfAtmState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filterModel!.atmStatusIndexOfAtmFilters
              .map((e) => CheckboxData2(
                  isChecked: selectedStatusList.contains(e.machinStatus), label: e.machinStatus, count: e.atmCount))
              .toList(),
          onChanged: onChanged,
        );
      },
    );
  }
}

class IndexOfAtmUptimeStatusWidget extends StatelessWidget {
  final List<String> selectedUptimeStatusList;
  final void Function(String label, bool isChecked) onChanged;
  const IndexOfAtmUptimeStatusWidget({super.key, required this.selectedUptimeStatusList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfAtmBloc, IndexOfAtmState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filterModel!.uptimeStatusIndexOfAtmFilter
              .map((e) => CheckboxData2(
                  isChecked: selectedUptimeStatusList.contains(e.uptimeStatus),
                  label: e.uptimeStatus,
                  count: e.atmCount))
              .toList(),
          onChanged: onChanged,
        );
      },
    );
  }
}

class IndexOfAtmSortWidget extends StatelessWidget {
  final int selectedSortId;
  final dynamic Function(dynamic) onTap;
  const IndexOfAtmSortWidget({super.key, required this.selectedSortId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfAtmBloc, IndexOfAtmState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return SortByWidget(
          sortingDataList: state.filterModel!.sortIndexOfAtmFilters
              .map((e) => SortingData(sortId: e.sortId, filterData: e.sortName))
              .toList(),
          selectedSortId: selectedSortId,
          onTap: onTap,
        );
      },
    );
  }
}
