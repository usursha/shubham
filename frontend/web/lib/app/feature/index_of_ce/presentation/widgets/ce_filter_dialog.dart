import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/range_slider_wrapper.dart';
import 'package:flutter_framework/app/feature/range_slider_wrapper/start_end_textfields.dart';
import 'package:ops360/Common_Widgets/filter_widgets/multi_select_widget.dart';
import 'package:ops360/app/feature/index_of_ce/presentation/bloc/index-of-ce-index/index_of_ce_index_bloc.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

import '../../../../../Common_Widgets/filter_widgets/filter_card_widget.dart';
import '../../../../../Common_Widgets/filter_widgets/models/filter_models.dart';
import '../../../../../Common_Widgets/filter_widgets/sort_by_widget.dart';
import '../bloc/model/ce_index_filter_selections.dart';

class CEFilterDialog extends StatefulWidget {
  CEIndexFilterSelection filterVarsTemp;
  CEFilterDialog({
    super.key,
    required this.filterVarsTemp,
  });

  @override
  State<CEFilterDialog> createState() => _CEFilterDialogState();
}

class _CEFilterDialogState extends State<CEFilterDialog> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
        label: "Sort Options",
        widget: _SortWidget(
          selectedSortId: widget.filterVarsTemp.sortId ?? 0,
          onTap: (val) {
            final selectedSortOption = context
                .read<IndexOfCEIndexBloc>()
                .state
                .filters
                .sortingData
                .firstWhereOrNull((e) => e.sortId == val);
            final updatedFilters = widget.filterVarsTemp.copyWith(
                sortId: val, sortOption: selectedSortOption?.filterData);
            setState(() => widget.filterVarsTemp = updatedFilters);
            context
                .read<IndexOfCEIndexBloc>()
                .add(UpdateFilterSelection(updatedFilters));
          },
        ),
      ),
      FilterModel(
        label: "MTD Txn Target",
        widget: _MtdTxnTargetRangeSection(
          selection: widget.filterVarsTemp,
          kMin: context
              .read<IndexOfCEIndexBloc>()
              .state
              .filters
              .minMaxValues
              .targetStart
              .toDouble(),
          kMax: context
              .read<IndexOfCEIndexBloc>()
              .state
              .filters
              .minMaxValues
              .targetEnd
              .toDouble(),
          onLocalUpdate: (updated) {
            setState(() => widget.filterVarsTemp = updated);
            context
                .read<IndexOfCEIndexBloc>()
                .add(UpdateFilterSelection(updated));
          },
        ),
      ),
      FilterModel(
        label: "City",
        count: widget.filterVarsTemp.cities.length,
        widget: CityMultiSelectWidget(
          selectedList: widget.filterVarsTemp.cities,
          onChanged: (list) {
            final updatedFilters = widget.filterVarsTemp.copyWith(city: list);

            setState(() => widget.filterVarsTemp = updatedFilters);
            context
                .read<IndexOfCEIndexBloc>()
                .add(UpdateFilterSelection(updatedFilters));
          },
        ),
      ),
    ];

    return ValueListenableBuilder(
      valueListenable: selectedFilterTab,
      builder: (context, value, _) {
        return BlocBuilder<IndexOfCEIndexBloc, IndexOfCEIndexState>(
          buildWhen: (context, state) => false,
          builder: (context, state) {
            return FilterCardWidget(
              filterAppliedCount: widget.filterVarsTemp.filterCount,
              isSelectDisabled: false,
              selectedFilterTab: selectedFilterTab.value,
              onFilterTap: (index) => selectedFilterTab.value = index,
              widgets: widgets,
              onSelectTap: () {
                final update = context
                    .read<IndexOfCEIndexBloc>()
                    .state
                    .filterSelection
                    .copyWith(pageNumber: 1, search: null);
                context.read<IndexOfCEIndexBloc>()
                  ..add(UpdateFilterSelection(update))
                  ..add(const GetCES())
                  ..add(const GetIndexOfCEsSearchData());
                Navigator.of(context).pop();
              },
              onClearTap: () {
                const update = CEIndexFilterSelection();
                setState(() {
                  widget.filterVarsTemp = update;
                  selectedFilterTab.value = 0;
                });

                context.read<IndexOfCEIndexBloc>()
                  ..add(const UpdateFilterSelection(update))
                  ..add(const GetCES())
                  ..add(const GetIndexOfCEsSearchData());
                Navigator.of(context).pop();
              },
            );
          },
        );
      },
    );
  }
}

class _SortWidget extends StatelessWidget {
  final int selectedSortId;
  final dynamic Function(dynamic) onTap;
  const _SortWidget({required this.selectedSortId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfCEIndexBloc, IndexOfCEIndexState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return SortByWidget(
          sortingDataList: (state.filters.sortingData ?? [])
              .map((e) =>
                  SortingData(sortId: e.sortId, filterData: e.filterData))
              .toList(),
          selectedSortId: selectedSortId,
          onTap: onTap,
        );
      },
    );
  }
}

class CityMultiSelectWidget extends StatelessWidget {
  final List<CheckboxData> selectedList;
  final ValueChanged<List<CheckboxData>> onChanged;

  const CityMultiSelectWidget({
    super.key,
    required this.selectedList,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<IndexOfCEIndexBloc, IndexOfCEIndexState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        final dataList = state.filters.cityList
            .map((e) => CheckboxData2(
                isChecked: selectedList.any((s) => s.label == e.name),
                label: e.name,
                count: e.count.toInt))
            .toList();

        return MultiSelectWidget(
          checkboxDataList: dataList,
          onChanged: (label, checked) {
            final updated = List<CheckboxData>.from(selectedList);
            checked
                ? updated.add(CheckboxData(label: label, isChecked: true))
                : updated.removeWhere((e) => e.label == label);
            onChanged(updated);
          },
        );
      },
    );
  }
}

class _MtdTxnTargetRangeSection extends StatefulWidget {
  final CEIndexFilterSelection selection;
  final double kMin;
  final double kMax;
  final ValueChanged<CEIndexFilterSelection> onLocalUpdate;

  const _MtdTxnTargetRangeSection({
    required this.kMin,
    required this.kMax,
    required this.selection,
    required this.onLocalUpdate,
  });

  @override
  State<_MtdTxnTargetRangeSection> createState() =>
      _MtdTxnTargetRangeSectionState();
}

class _MtdTxnTargetRangeSectionState extends State<_MtdTxnTargetRangeSection> {
  late final ValueNotifier<RangeValues> sliderRange;
  late final TextEditingController startCtrl;
  late final TextEditingController endCtrl;

  double get _initialStart => (widget.selection.mtdTxnTargetStart != null &&
          widget.selection.mtdTxnTargetStart!.isNotEmpty)
      ? (double.tryParse(widget.selection.mtdTxnTargetStart!) ?? widget.kMin)
      : widget.kMin;

  double get _initialEnd => (widget.selection.mtdTxnTargetEnd != null &&
          widget.selection.mtdTxnTargetEnd!.isNotEmpty)
      ? (double.tryParse(widget.selection.mtdTxnTargetEnd!) ?? widget.kMax)
      : widget.kMax;

  @override
  void initState() {
    super.initState();

    // clamp and normalize
    double s = _initialStart.clamp(widget.kMin, widget.kMax);
    double e = _initialEnd.clamp(widget.kMin, widget.kMax);
    if (s > e) {
      final t = s;
      s = e;
      e = t;
    }

    sliderRange = ValueNotifier(RangeValues(s, e));
    startCtrl = TextEditingController(text: s.toStringAsFixed(0));
    endCtrl = TextEditingController(text: e.toStringAsFixed(0));
  }

  @override
  void dispose() {
    startCtrl.dispose();
    endCtrl.dispose();
    sliderRange.dispose();
    super.dispose();
  }

  void _pushToBlocAndLocal(RangeValues v) {
    // Prepare strings as CEIndexFilterSelection expects String?
    final updated = widget.selection.copyWith(
      mtdTxnTargetStart: v.start.toStringAsFixed(0),
      mtdTxnTargetEnd: v.end.toStringAsFixed(0),
    );
    widget.onLocalUpdate(updated);
  }

  void _onSliderChanged(RangeValues val) {
    double s = val.start.clamp(widget.kMin, widget.kMax);
    double e = val.end.clamp(widget.kMin, widget.kMax);
    if (s > e) {
      final t = s;
      s = e;
      e = t;
    }
    final fixed = RangeValues(s, e);
    sliderRange.value = fixed;
    startCtrl.text = fixed.start.toStringAsFixed(0);
    endCtrl.text = fixed.end.toStringAsFixed(0);
    _pushToBlocAndLocal(fixed);
  }

  void _onTextChanged({double? start, double? end}) {
    double s = start ?? sliderRange.value.start;
    double e = end ?? sliderRange.value.end;

    s = s.clamp(widget.kMin, widget.kMax);
    e = e.clamp(widget.kMin, widget.kMax);
    if (s > e) {
      e = s;
      endCtrl.text = e.toStringAsFixed(0);
    }
    final fixed = RangeValues(s, e);
    if (fixed != sliderRange.value) {
      sliderRange.value = fixed;
      startCtrl.value = startCtrl.value.copyWith(
        text: fixed.start.toStringAsFixed(0),
        selection: TextSelection.collapsed(
            offset: fixed.start.toStringAsFixed(0).length),
      );
      endCtrl.value = endCtrl.value.copyWith(
        text: fixed.end.toStringAsFixed(0),
        selection: TextSelection.collapsed(
            offset: fixed.end.toStringAsFixed(0).length),
      );
      _pushToBlocAndLocal(fixed);
    } else {
      _pushToBlocAndLocal(fixed);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ValueListenableBuilder<RangeValues>(
            valueListenable: sliderRange,
            builder: (context, value, _) {
              return RangeSliderWrapper2(
                label: "Range",
                rangeValue: value,
                onChanged: _onSliderChanged,
              );
            },
          ),
          const SizedBox(height: 8),
          StartEndTextFieldsWrapper(
            maxLength: 6,
            rangeValues: sliderRange.value,
            startInitialValue: widget.kMin,
            endInitialValue: widget.kMax,
            startController: startCtrl,
            endController: endCtrl,
            isValidValue: (bool ok) {},
            onChanged: ({double? start, double? end}) {
              _onTextChanged(start: start, end: end);
            },
          ),
        ],
      ),
    );
  }
}
