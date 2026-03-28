import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/multi_select_widget.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/presentation/bloc/model/temprary_auto_mapping_filter_selections.dart';

import '../bloc/temporary_auto_mapping/temporary_auto_mapping_bloc.dart';

class TemporaryAutoMappingFilterDialogWidget extends StatelessWidget {
  const TemporaryAutoMappingFilterDialogWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
      buildWhen: (previous, current) => previous.filterSelections != current.filterSelections || previous.filters != current.filters,
      builder: (context, state) {
        final filterSelection = state.filterSelections;

        final List<FilterModel> widgets = [
          FilterModel(
            label: "Bank",
            count: filterSelection.selectedBankFilters.length,
            widget: TemporaryAutoMappingBankWidget(
              selectedBankFilters: filterSelection.selectedBankFilters,
              onChanged: ( String bankName, bool isSelected) {
                _updateBankFilters(context, filterSelection, bankName, isSelected);
              },
            ),
          ),
          FilterModel(
            label: "City",
            count: filterSelection.selectedCityFilters.length,
            widget: TemporaryAutoMappingCityWidget(
              selectedCityFilters: filterSelection.selectedCityFilters,
              onChanged: ( String cityName, bool isSelected) {
                _updateCityFilters(context, filterSelection, cityName, isSelected);
              },
            ),
          ),
        ];

        return _FilterDialogContent(
          filterSelection: filterSelection,
          widgets: widgets,
        );
      },
    );
  }

  void _updateBankFilters(
    BuildContext context,
    TemporaryAutoMappingFilterSelections currentFilters,
    String bankName,
    bool isSelected,
  ) {
    final currentBankFilters = List<CheckboxData2>.from(currentFilters.bankFilters);

    final existingIndex = currentBankFilters.indexWhere(
      (filter) => filter.label == bankName,
    );

    if (existingIndex != -1) {
      currentBankFilters[existingIndex] = currentBankFilters[existingIndex].copyWith(
        isChecked: isSelected,
      );
    } else if (isSelected) {
      currentBankFilters.add(CheckboxData2(
        isChecked: true,
        label: bankName,
        count: 0,
      ));
    }

    final updatedFilters = currentFilters.copyWith(
      bankFilters: currentBankFilters,
    );

    final bloc = context.read<TemporaryAutoMappingBloc>();
    bloc.add(UpdateSelectedFiltersEvent(filterSelections: updatedFilters));
  }

  void _updateCityFilters(
    BuildContext context,
    TemporaryAutoMappingFilterSelections currentFilters,
    String cityName,
    bool isSelected,
  ) {
    final currentCityFilters = List<CheckboxData2>.from(currentFilters.cityFilters);

    final existingIndex = currentCityFilters.indexWhere(
      (filter) => filter.label == cityName,
    );

    if (existingIndex != -1) {
      currentCityFilters[existingIndex] = currentCityFilters[existingIndex].copyWith(
        isChecked: isSelected,
      );
    } else if (isSelected) {
      currentCityFilters.add(CheckboxData2(
        isChecked: true,
        label: cityName,
        count: 0, // Will be updated from state
      ));
    }

    final updatedFilters = currentFilters.copyWith(
      cityFilters: currentCityFilters,
    );

    final bloc = context.read<TemporaryAutoMappingBloc>();
    bloc.add(UpdateSelectedFiltersEvent(filterSelections: updatedFilters));
  }
}

class _FilterDialogContent extends StatefulWidget {
  final TemporaryAutoMappingFilterSelections filterSelection;
  final List<FilterModel> widgets;

  const _FilterDialogContent({
    required this.filterSelection,
    required this.widgets,
  });

  @override
  State<_FilterDialogContent> createState() => _FilterDialogContentState();
}

class _FilterDialogContentState extends State<_FilterDialogContent> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  void dispose() {
    selectedFilterTab.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: selectedFilterTab,
      builder: (context, selectedTab, child) {
        return BlocSelector<TemporaryAutoMappingBloc, TemporaryAutoMappingState, int>(
          selector: (state) => state.filterSelections.activeFilterCount,
          builder: (context, filterAppliedCount) {
            return FilterCardWidget(
              filterAppliedCount: filterAppliedCount,
              isSelectDisabled: false,
              selectedFilterTab: selectedTab,
              onFilterTap: (value) {
                if (selectedFilterTab.value != value) {
                  selectedFilterTab.value = value;
                }
              },
              widgets: widget.widgets,
              onSelectTap: () => _onApplyFilters(context),
              onClearTap: () => _onClearFilters(context),
            );
          },
        );
      },
    );
  }

  void _onApplyFilters(BuildContext context) {
    final bloc = context.read<TemporaryAutoMappingBloc>();
    final updatedFilters = widget.filterSelection.copyWith(
      pageNumber: 1,
      pageSize: 10,
      searchQuery: '',
    );

    bloc
      ..add(UpdateSelectedFiltersEvent(filterSelections: updatedFilters))
      ..add(const GetFilteredAndPaginatedATMsEvent());

    Navigator.of(context).pop();
  }

  void _onClearFilters(BuildContext context) {
    selectedFilterTab.value = 0;

    final bloc = context.read<TemporaryAutoMappingBloc>();
    final clearedFilters = TemporaryAutoMappingFilterSelections.initial();

    bloc
      ..add(UpdateSelectedFiltersEvent(filterSelections: clearedFilters))
      ..add(const GetFilteredAndPaginatedATMsEvent());
  }
}

class TemporaryAutoMappingBankWidget extends StatelessWidget {
  final List<CheckboxData2> selectedBankFilters;
  final void Function(String bankName, bool isChecked) onChanged;

  const TemporaryAutoMappingBankWidget({
    super.key,
    required this.selectedBankFilters,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
      buildWhen: (previous, current) => previous.filters != current.filters,
      builder: (context, state) {
        if (state.filters == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final checkboxDataList = state.filters!.bankFilters.map((bankFilter) {
          final isSelected = selectedBankFilters.any(
            (selected) => selected.label == bankFilter.bankName,
          );

          return CheckboxData2(
            isChecked: isSelected,
            label: bankFilter.bankName,
            count: bankFilter.bankCount,
          );
        }).toList();

        return MultiSelectWidget(
          checkboxDataList: checkboxDataList,
          onChanged: (label, isChecked) {
            final bankFilter = state.filters!.bankFilters.firstWhereOrNull(
              (filter) => filter.bankName == label,
            );
            if (bankFilter != null) {
              onChanged( bankFilter.bankName, isChecked);
            }
          },
        );
      },
    );
  }
}

class TemporaryAutoMappingCityWidget extends StatelessWidget {
  final List<CheckboxData2> selectedCityFilters;
  final void Function(String cityName, bool isChecked) onChanged;

  const TemporaryAutoMappingCityWidget({
    super.key,
    required this.selectedCityFilters,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TemporaryAutoMappingBloc, TemporaryAutoMappingState>(
      buildWhen: (previous, current) => previous.filters != current.filters,
      builder: (context, state) {
        if (state.filters == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final checkboxDataList = state.filters!.cityFilters.map((cityFilter) {
          final isSelected = selectedCityFilters.any(
            (selected) => selected.label == cityFilter.cityName,
          );

          return CheckboxData2(
            isChecked: isSelected,
            label: cityFilter.cityName,
            count: cityFilter.cityCount,
          );
        }).toList();

        return MultiSelectWidget(
          checkboxDataList: checkboxDataList,
          onChanged: (label, isChecked) {
            final cityFilter = state.filters!.cityFilters.firstWhereOrNull(
              (filter) => filter.cityName == label,
            );
            if (cityFilter != null) {
              onChanged( cityFilter.cityName, isChecked);
            }
          },
        );
      },
    );
  }
}
