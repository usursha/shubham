import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/multi_select_widget.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bm_filter_vars.dart';
import 'package:ops360/app/feature/bulk_mapping/presentation/bloc/bulk_mapping_bloc.dart';

class BulkMappingFilterDialogWidget extends StatefulWidget {
  final BMFilterVars filterVarsTemp;

  const BulkMappingFilterDialogWidget({super.key, required this.filterVarsTemp});

  @override
  State<BulkMappingFilterDialogWidget> createState() => _BulkMappingFilterDialogWidgetState();
}

class _BulkMappingFilterDialogWidgetState extends State<BulkMappingFilterDialogWidget> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
          label: "Bank",
          count: widget.filterVarsTemp.selectedBanks.length,
          widget: BulkMappingBankWidget(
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
          label: "City",
          count: widget.filterVarsTemp.selectedCity.length,
          widget: BulkMappingCityWidget(
            selectedGradeList: widget.filterVarsTemp.selectedCity,
            onChanged: (String cityLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!widget.filterVarsTemp.selectedCity.contains(cityLabel)) {
                    widget.filterVarsTemp.selectedCity.add(cityLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  widget.filterVarsTemp.selectedCity.remove(cityLabel);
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
              context.read<BulkMappingBloc>().add(BMSearchAndFilterAtmsEvent(selectedFilterVars: widget.filterVarsTemp.copyWith()));
              // context.read<IndexOfAtmBloc>().add(const GetSearchDataEvent());
              // context.read<IndexOfAtmBloc>().add(const GetIndexOfATMListEvent());

              Navigator.of(context).pop();
            },
            onClearTap: () {
              setState(() {
                widget.filterVarsTemp.clear();
                selectedFilterTab.value = 0;
              });
            },
          );
        });
  }
}

class BulkMappingBankWidget extends StatelessWidget {
  final List<String> selectedBankList;
  final void Function(String label, bool isChecked) onChanged;
  const BulkMappingBankWidget({super.key, required this.selectedBankList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<BulkMappingBloc, BulkMappingState>(
      customStatusExtractor: (state) => state.bmFilterModelStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.bmFilterModel!.bankCounts
              .map((e) => CheckboxData2(isChecked: selectedBankList.contains(e.bankName), label: e.bankName, count: e.count))
              .toList(),
          onChanged: onChanged,
        );
      },
    );
  }
}

class BulkMappingCityWidget extends StatelessWidget {
  final List<String> selectedGradeList;
  final void Function(String label, bool isChecked) onChanged;
  const BulkMappingCityWidget({super.key, required this.selectedGradeList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<BulkMappingBloc, BulkMappingState>(
      customStatusExtractor: (state) => state.bmFilterModelStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.bmFilterModel!.cityCounts
              .map((e) => CheckboxData2(isChecked: selectedGradeList.contains(e.cityName), label: e.cityName, count: e.count))
              .toList(),
          onChanged: onChanged,
        );
      },
    );
  }
}
