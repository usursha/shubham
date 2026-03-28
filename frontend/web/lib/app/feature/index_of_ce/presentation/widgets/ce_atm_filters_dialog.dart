import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/multi_select_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/sort_by_widget.dart';

import 'package:ops360/app/feature/index_of_ce/presentation/bloc/ce_details/ce_details/ce_details_bloc.dart';


import '../bloc/ce_details/model/ce_atm_filter_selection.dart';

class CEATMsFilterDialogWidget extends StatefulWidget {
  CEATMFilterSelection filterSelection;
  CEATMsFilterDialogWidget({super.key, required this.filterSelection});

  @override
  State<CEATMsFilterDialogWidget> createState() => _CEATMsFilterDialogWidgetState();
}

class _CEATMsFilterDialogWidgetState extends State<CEATMsFilterDialogWidget> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
          label: "Sort",
          widget: IndexOfAtmSortWidget(
            selectedSortId: widget.filterSelection.sortId ?? -1,
            onTap: (val) {
              final selectedSortOption =
                  context.read<IndexOfCEDetailsBloc>().state.filters?.sortIndexOfAtmFilters.firstWhereOrNull((e) => e.sortId == val);
              final updatedFilters = widget.filterSelection.copyWith(sortId: val, sortOption: selectedSortOption?.sortName);
              setState(() => widget.filterSelection = updatedFilters);
              context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updatedFilters));
            },
          )),
      FilterModel(
        label: "Bank",
        count: widget.filterSelection.bank.length,
        widget: IndexOfAtmBankWidget(
          selectedBankList: widget.filterSelection.bank,
          onChanged: (String bankLabel, bool isSelected) {
            final current = widget.filterSelection.bank;
            final next =
                isSelected ? (current.contains(bankLabel) ? current : [...current, bankLabel]) : current.where((e) => e != bankLabel).toList();

            final updated = widget.filterSelection.copyWith(bank: next);
            setState(() => widget.filterSelection = updated);
            context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updated));
          },
        ),
      ),

      // Grade
      FilterModel(
        label: "Grade",
        count: widget.filterSelection.grade.length,
        widget: IndexOfAtmGradeWidget(
          selectedGradeList: widget.filterSelection.grade,
          onChanged: (String gradeLabel, bool isSelected) {
            final current = widget.filterSelection.grade;
            final next =
                isSelected ? (current.contains(gradeLabel) ? current : [...current, gradeLabel]) : current.where((e) => e != gradeLabel).toList();

            final updated = widget.filterSelection.copyWith(grade: next);
            setState(() => widget.filterSelection = updated);
            context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updated));
          },
        ),
      ),

      // Status
      FilterModel(
        label: "Status",
        count: widget.filterSelection.status.length,
        widget: IndexOfAtmStatusWidget(
          selectedStatusList: widget.filterSelection.status,
          onChanged: (String statusLabel, bool isSelected) {
            final current = widget.filterSelection.status;
            final next =
                isSelected ? (current.contains(statusLabel) ? current : [...current, statusLabel]) : current.where((e) => e != statusLabel).toList();

            final updated = widget.filterSelection.copyWith(status: next);
            setState(() => widget.filterSelection = updated);
            context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updated));
          },
        ),
      ),

      // Uptime Status
      FilterModel(
        label: "Uptime Status",
        count: widget.filterSelection.uptimeStatus.length,
        widget: IndexOfAtmUptimeStatusWidget(
          selectedUptimeStatusList: widget.filterSelection.uptimeStatus,
          onChanged: (String uptimeLabel, bool isSelected) {
            final current = widget.filterSelection.uptimeStatus;
            final next =
                isSelected ? (current.contains(uptimeLabel) ? current : [...current, uptimeLabel]) : current.where((e) => e != uptimeLabel).toList();

            final updated = widget.filterSelection.copyWith(uptimeStatus: next);
            setState(() => widget.filterSelection = updated);
            context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updated));
          },
        ),
      ),
    ];

    return ValueListenableBuilder(
        valueListenable: selectedFilterTab,
        builder: (context, value, child) {
          return FilterCardWidget(
            filterAppliedCount: widget.filterSelection.activeFilterCount,
            isSelectDisabled: false,
            selectedFilterTab: selectedFilterTab.value,
            onFilterTap: (value) {
              if (selectedFilterTab.value != value) {
                selectedFilterTab.value = value;
              }
            },
            widgets: widgets,
            onSelectTap: () {
              final updatedFilters = widget.filterSelection.copyWith(pageNumber: 1, pageSize: 10, searchText: '');
              setState(() => widget.filterSelection = updatedFilters);
              context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updatedFilters));
              context.read<IndexOfCEDetailsBloc>().add(const GetCEATMSearchData());
              context.read<IndexOfCEDetailsBloc>().add(const GetCEATMs());

              Navigator.of(context).pop();
            },
            onClearTap: () {
              final updatedFilters = CEATMFilterSelection(pageNumber: 1, pageSize: 10, userId: widget.filterSelection.userId);
              setState(() {
                widget.filterSelection = updatedFilters;
                selectedFilterTab.value = 0;
              });

              context.read<IndexOfCEDetailsBloc>().add(UpdateCEATMFilterSelection(updatedFilters));
              context.read<IndexOfCEDetailsBloc>().add(const GetCEATMSearchData());
              context.read<IndexOfCEDetailsBloc>().add(const GetCEATMs());
            },
          );
        });
  }
}

class IndexOfAtmBankWidget extends StatelessWidget {
  final List<String> selectedBankList;
  final void Function(String label, bool isChecked) onChanged;
  const IndexOfAtmBankWidget({super.key, required this.selectedBankList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filters!.bankIndexOfAtmFilters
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
    return BlocBuilderWrapper<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filters!.gradeIndexOfAtmFilters
              .map((e) => CheckboxData2(isChecked: selectedGradeList.contains(e.grade), label: e.grade, count: e.atmCount))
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
    return BlocBuilderWrapper<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filters!.atmStatusIndexOfAtmFilters
              .map((e) => CheckboxData2(isChecked: selectedStatusList.contains(e.machinStatus), label: e.machinStatus, count: e.atmCount))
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
    return BlocBuilderWrapper<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.filters!.uptimeStatusIndexOfAtmFilter
              .map((e) => CheckboxData2(isChecked: selectedUptimeStatusList.contains(e.uptimeStatus), label: e.uptimeStatus, count: e.atmCount))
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
    return BlocBuilderWrapper<IndexOfCEDetailsBloc, IndexOfCEDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return SortByWidget(
          sortingDataList: state.filters!.sortIndexOfAtmFilters.map((e) => SortingData(sortId: e.sortId, filterData: e.sortName)).toList(),
          selectedSortId: selectedSortId,
          onTap: onTap,
        );
      },
    );
  }
}
