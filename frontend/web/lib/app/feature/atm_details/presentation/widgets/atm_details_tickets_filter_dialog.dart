// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';

import '../../../../../Common_Widgets/filter_widgets/filter_card_widget.dart';
import '../../../../../Common_Widgets/filter_widgets/models/filter_models.dart';
import '../../../../../Common_Widgets/filter_widgets/multi_select_widget.dart';
import '../../../../../Common_Widgets/filter_widgets/sort_by_widget.dart';

import '../../data/models/adt_filter_vars.dart';
import '../../data/models/date_range_filter.dart';
import '../../data/models/ticket_aging.dart';

import 'creation_date_filter.dart';
import 'ticket_aging_widget.dart';

class AtmDetailsTicketsFilterDialog extends StatefulWidget {
  ADTFilterVars filterVarsTemp;
  final String atmId;
  AtmDetailsTicketsFilterDialog({
    super.key,
    required this.filterVarsTemp,
    required this.atmId,
  });

  @override
  State<AtmDetailsTicketsFilterDialog> createState() => _AtmDetailsTicketsFilterDialogState();
}

class _AtmDetailsTicketsFilterDialogState extends State<AtmDetailsTicketsFilterDialog> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
        label: "Sort",
        widget: ATMDetailsTicketSortWidget(
          selectedSortId: widget.filterVarsTemp.selectedSortId ?? 0,
          onTap: (val) {
            final updatedFilters = widget.filterVarsTemp.copyWith(selectedSortId: val);
            setState(() => widget.filterVarsTemp = updatedFilters);
            context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
          },
        ),
      ),
      FilterModel(
        label: "Ticket Type",
        widget: TicketTypeWidget(
          selectedTypeId: widget.filterVarsTemp.selectedTicketType ?? 0,
          onChanged: (val) {
            final updatedFilters = widget.filterVarsTemp.copyWith(selectedTicketType: val);
            setState(() => widget.filterVarsTemp = updatedFilters);
            context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
          },
        ),
      ),

      FilterModel(
        label: "Category",
        count: widget.filterVarsTemp.selectedCategories?.length ?? 0,
        widget: CategoryMultiSelectWidget(
          selectedList: widget.filterVarsTemp.selectedCategories ?? [],
          onChanged: (list) {
            final updatedFilters = widget.filterVarsTemp.copyWith(selectedCategories: list);
            setState(() => widget.filterVarsTemp = updatedFilters);
            context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
          },
        ),
      ),

      FilterModel(
        label: "Owner",
        count: widget.filterVarsTemp.selectedOwner?.length ?? 0,
        widget: OwnerMultiSelectWidget(
          selectedList: widget.filterVarsTemp.selectedOwner ?? [],
          onChanged: (list) {
            final updatedFilters = widget.filterVarsTemp.copyWith(selectedOwner: list);
            setState(() => widget.filterVarsTemp = updatedFilters);
            context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
          },
        ),
      ),

      FilterModel(
        label: "Sub Category",
        count: widget.filterVarsTemp.selectedSubCategoryTypes?.length ?? 0,
        widget: SubCategoryMultiSelectWidget(
          selectedList: widget.filterVarsTemp.selectedSubCategoryTypes ?? [],
          onChanged: (list) {
            final updatedFilters = widget.filterVarsTemp.copyWith(selectedSubCategoryTypes: list);
            setState(() => widget.filterVarsTemp = updatedFilters);

            context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
          },
        ),
      ),

      FilterModel(
        label: "Status",
        count: widget.filterVarsTemp.selectedStatus?.length ?? 0,
        widget: StatusMultiSelectWidget(
          selectedList: widget.filterVarsTemp.selectedStatus ?? [],
          onChanged: (list) {
            final updatedFilters = widget.filterVarsTemp.copyWith(selectedStatus: list);
            setState(() => widget.filterVarsTemp = updatedFilters);

            context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
          },
        ),
      ),

      // FilterModel(
      //   label: "Delayed By",
      //   count: widget.filterVarsTemp.selectedStatus?.length ?? 0,
      //   widget: DelayedByMultiSelectWidget(
      //     selectedList: widget.filterVarsTemp.de. ?? [],
      //     onChanged: (list) => setState(() => widget.filterVarsTemp =
      //         widget.filterVarsTemp.copyWith(selectedStatus: list)),
      //   ),
      // ),
      FilterModel(
        label: "Vendor",
        count: widget.filterVarsTemp.selectedVendor?.length ?? 0,
        widget: StatusMultiSelectWidget(
          selectedList: widget.filterVarsTemp.selectedVendor ?? [],
          onChanged: (list) {
            final updatedFilters = widget.filterVarsTemp.copyWith(selectedVendor: list);

            setState(() => widget.filterVarsTemp = updatedFilters);
            context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
          },
        ),
      ),

      FilterModel(
        label: 'Ticket Aging',
        widget: BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
          builder: (context, state) {
            return TicketAgingWidget(
                ticketAgingDayOptions: state.ticketSummaryFilter?.ticketAgingDayOptions ?? [],
                ticketAgingHourOptions: state.ticketSummaryFilter?.ticketAgingHourOptions ?? [],
                selectedHour: widget.filterVarsTemp.ticketAgingHr,
                selectedDay: widget.filterVarsTemp.ticketAgingDay,
                ticketAgingDayStart: widget.filterVarsTemp.ticketAgingDayStart,
                ticketAgingDayEnd: widget.filterVarsTemp.ticketAgingDayEnd,
                ticketAgingHrFrom: widget.filterVarsTemp.ticketAgingHrFrom,
                ticketAgingHrTo: widget.filterVarsTemp.ticketAgingHrTo,
                selectedRangeUnit: widget.filterVarsTemp.rangeUnit,
                onUnitSelection: (RangeUnit newUnit) {
                  if (newUnit == widget.filterVarsTemp.rangeUnit) return;
                  final updatedFilters = widget.filterVarsTemp.copyWith(
                    rangeUnit: newUnit,
                    ticketAgingHr: null,
                    ticketAgingHrTo: null,
                    ticketAgingHrFrom: null,
                    ticketAgingDay: null,
                    ticketAgingDayEnd: null,
                    ticketAgingDayStart: null,
                  );
                  setState(() => widget.filterVarsTemp = updatedFilters);
                  context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
                },
                onDaySelection: (String? ticketAgingDay, String? ticketAgingDayStart, String? ticketAgingDayEnd) {
                  final updatedFilters = widget.filterVarsTemp.copyWith(
                    ticketAgingHr: null,
                    ticketAgingHrTo: null,
                    ticketAgingHrFrom: null,
                    ticketAgingDay: ticketAgingDay,
                    ticketAgingDayEnd: ticketAgingDayEnd,
                    ticketAgingDayStart: ticketAgingDayStart,
                  );
                  setState(() => widget.filterVarsTemp = updatedFilters);
                  context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
                },
                onHourSelection: (String? ticketAgingHr, String? ticketAgingHrFrom, String? ticketAgingHrTo) {
                  final updatedFilters = widget.filterVarsTemp.copyWith(
                    ticketAgingHr: ticketAgingHr,
                    ticketAgingHrTo: ticketAgingHrTo,
                    ticketAgingHrFrom: ticketAgingHrFrom,
                    ticketAgingDay: null,
                    ticketAgingDayEnd: null,
                    ticketAgingDayStart: null,
                  );
                  setState(() => widget.filterVarsTemp = updatedFilters);
                  context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
                });
          },
        ),
      ),

      FilterModel(
        label: "Creation Date",
        widget: BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
          builder: (context, state) {
            return CreationDateWidget(
              creationDate: widget.filterVarsTemp.creationDate,
              creationDateFrom: widget.filterVarsTemp.creationDateFrom,
              creationDateTo: widget.filterVarsTemp.creationDateTo,
              options: state.ticketSummaryFilter?.creationDateOptions ?? [],
              onSelection: (creationDate, from, to) {
                final updatedFilters = widget.filterVarsTemp.copyWith(
                  creationDate: creationDate,
                  creationDateFrom: from,
                  creationDateTo: to,
                );
                setState(() => widget.filterVarsTemp = updatedFilters);
                context.read<AtmDetailsBloc>().add(SaveFiltersEvent(updatedFilters));
              },
            );
          },
        ),
      ),
    ];

    return ValueListenableBuilder(
      valueListenable: selectedFilterTab,
      builder: (context, value, _) {
        return BlocBuilder<AtmDetailsBloc, AtmDetailsState>(
          buildWhen: (context, state) => false,
          builder: (context, state) {
            return FilterCardWidget(
              filterAppliedCount: widget.filterVarsTemp.appliedFilterCount,
              isSelectDisabled: false,
              selectedFilterTab: selectedFilterTab.value,
              onFilterTap: (index) => selectedFilterTab.value = index,
              widgets: widgets,
              onSelectTap: () {
                final page = state.filterVars.pageNumber;
                if (page > 1) {
                  context.read<AtmDetailsBloc>().add(ResetPagination());
                }
                context.read<AtmDetailsBloc>().add(GetATMTickets(widget.atmId));
                context.read<AtmDetailsBloc>().add(GetATMTicketsSearchList(widget.atmId));
                // context.read<AtmDetailsBloc>().add(const GetSearchDataEvent());
                Navigator.of(context).pop();
              },
              onClearTap: () {
                setState(() {
                  widget.filterVarsTemp = ADTFilterVars.initial();
                  selectedFilterTab.value = 0;
                });
                context.read<AtmDetailsBloc>().add(ResetPagination());
                context.read<AtmDetailsBloc>()
                  ..add(SaveFiltersEvent(ADTFilterVars.initial()))
                  ..add(GetATMTickets(widget.atmId));
                context.read<AtmDetailsBloc>().add(GetATMTicketsSearchList(widget.atmId));
                Navigator.of(context).pop();
              },
            );
          },
        );
      },
    );
  }
}

class ATMDetailsTicketSortWidget extends StatelessWidget {
  final int selectedSortId;
  final dynamic Function(dynamic) onTap;
  const ATMDetailsTicketSortWidget({super.key, required this.selectedSortId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return SortByWidget(
          sortingDataList: (state.ticketSummaryFilter?.sortOptions ?? [])
              .map((e) => SortingData(sortId: e.sortId, filterData: e.sortName))
              .toList(),
          selectedSortId: selectedSortId,
          onTap: onTap,
        );
      },
    );
  }
}

class TicketTypeWidget extends StatelessWidget {
  final int selectedTypeId;
  final ValueChanged<int> onChanged;

  const TicketTypeWidget({
    super.key,
    required this.selectedTypeId,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        final ticketTypes = state.ticketSummaryFilter?.ticketTypeOptions ?? [];

        return SortByWidget(
          sortingDataList: ticketTypes
              .where((value) =>
                  value.ticketTypeName.toLowerCase() == 'down' || value.ticketTypeName.toLowerCase() == 'all')
              .map((e) => SortingData(sortId: e.ticketTypeId, filterData: e.ticketTypeName))
              .toList(),
          selectedSortId: selectedTypeId,
          onTap: (p) => onChanged(p),
        );
      },
    );
  }
}

class CategoryMultiSelectWidget extends StatelessWidget {
  final List<CheckboxData> selectedList;
  final ValueChanged<List<CheckboxData>> onChanged;

  const CategoryMultiSelectWidget({
    super.key,
    required this.selectedList,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        final dataList = state.ticketSummaryFilter?.categoryOptions ?? [];

        return MultiSelectWidget(
          checkboxDataList: dataList
              .map((e) => CheckboxData2(
                  label: e.categoryName,
                  count: e.categoryCount,
                  isChecked: selectedList.any((s) => s.label == e.categoryName)))
              .toList(),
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

class SubCategoryMultiSelectWidget extends StatelessWidget {
  final List<CheckboxData> selectedList;
  final ValueChanged<List<CheckboxData>> onChanged;

  const SubCategoryMultiSelectWidget({
    super.key,
    required this.selectedList,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        final dataList = state.ticketSummaryFilter?.subCallTypeOptions ?? [];

        return MultiSelectWidget(
          checkboxDataList: dataList
              .map((e) => CheckboxData2(
                  label: e.subCallTypeName,
                  count: e.subCallTypeCount,
                  isChecked: selectedList.any((s) => s.label == e.subCallTypeName)))
              .toList(),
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

class StatusMultiSelectWidget extends StatelessWidget {
  final List<CheckboxData> selectedList;
  final ValueChanged<List<CheckboxData>> onChanged;

  const StatusMultiSelectWidget({
    super.key,
    required this.selectedList,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        final dataList = state.ticketSummaryFilter?.statusOptions ?? [];

        return MultiSelectWidget(
          checkboxDataList: dataList
              .map((e) => CheckboxData2(
                  label: e.statusName,
                  count: e.statusCount,
                  isChecked: selectedList.any((s) => s.label == e.statusName)))
              .toList(),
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

class OwnerMultiSelectWidget extends StatelessWidget {
  final List<CheckboxData> selectedList;
  final ValueChanged<List<CheckboxData>> onChanged;

  const OwnerMultiSelectWidget({
    super.key,
    required this.selectedList,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        final dataList = state.ticketSummaryFilter?.ownerOptions ?? [];

        return MultiSelectWidget(
          checkboxDataList: dataList
              .map((e) => CheckboxData2(
                  label: e.ownerName, count: e.ownerCount, isChecked: selectedList.any((s) => s.label == e.ownerName)))
              .toList(),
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

class VendorDropdownWidget extends StatelessWidget {
  final int selectedVendorId;
  final ValueChanged<ValueNotifier<int>> onChanged;

  const VendorDropdownWidget({
    super.key,
    required this.selectedVendorId,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        final vendors = state.ticketSummaryFilter?.vendorOptions ?? [];

        return DropdownButton<int>(
          value: selectedVendorId,
          isExpanded: true,
          onChanged: (val) => onChanged(ValueNotifier(val ?? 0)),
          items: vendors
              .map((vendor) => DropdownMenuItem(
                    value: vendor.vendorId,
                    child: Text(vendor.vendorName),
                  ))
              .toList(),
        );
      },
    );
  }
}

class RangeFilterWidget extends StatelessWidget {
  final String label;
  final RangeFilter rangeFilter;
  final ValueChanged<RangeFilter> onChanged;

  const RangeFilterWidget({
    super.key,
    required this.label,
    required this.rangeFilter,
    required this.onChanged,
  });

  bool get _isCustom => rangeFilter.selection.kind == RangeKind.custom;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final unit = rangeFilter.unit;
    final presets = rangeFilter.presets.where((p) => p.unit == unit).toList();

    final String? selectedValue = switch (rangeFilter.selection.kind) {
      RangeKind.preset => rangeFilter.selection.presetId,
      RangeKind.custom => '_custom_',
      RangeKind.all => null,
    };

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row: "Select format" + unit switcher
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Select format', style: theme.textTheme.titleMedium),
              // _UnitSwitcher(
              //   unit: unit,
              //   onChanged: (next) => onChanged(rangeFilter.switchUnit(next)),
              // ),

              // WebSegmentControlWrapper(
              //   index: 0,
              //   height: 44,
              //   padding: const EdgeInsets.symmetric(horizontal: 58),
              //   backgroundColor: ColorWrapper.onLayerInverse,
              //   onChange: (int? value) {
              //     // print(value);
              //     // if (value != null) {
              //     //   atmDetailsBloc.add(ChangeTabEvent(tabIndex: value));
              //     //   pageController.animateToPage(value, // Use animateToPage
              //     //       duration: const Duration(milliseconds: 300),
              //     //       curve: Curves.easeIn);
              //     // }
              //   },
              //   children: [
              //     WebSegmentItem(count: 0, isBadge: false, title: "Time", image: image.),
              //     WebSegmentItem(count: 0, isBadge: false, title: "Day"),
              //   ],
              // ),
            ],
          ),
          const SizedBox(height: 12),

          // Section label (Ticket aging / custom label)
          Text(label, style: theme.textTheme.titleSmall),

          const SizedBox(height: 8),

          // Vertical radio list of presets
          ...presets.map((p) {
            return RadioButtonWrapper(
              title: p.label,
              value: p.id,
              groupValue: selectedValue,
              onTap: (_) {
                onChanged(
                  rangeFilter.copyWith(selection: RangeSelection.preset(p.id)),
                );
              },
            );
          }),

          // Custom range radio item
          RadioListTile<String>(
            dense: true,
            title: Text(unit == RangeUnit.hours ? 'Custom time range' : 'Custom day range'),
            subtitle: _isCustom ? Text(_customSubtitle(rangeFilter), style: theme.textTheme.bodySmall) : null,
            value: '_custom_',
            groupValue: selectedValue,
            onChanged: (_) {
              // When switching to custom, initialize a sensible default
              final defFrom = unit == RangeUnit.hours ? 0 : 1;
              final defTo = unit == RangeUnit.hours ? 6 : 4;
              onChanged(
                rangeFilter.copyWith(selection: RangeSelection.custom(from: defFrom, to: defTo)),
              );
            },
          ),

          // Custom editors (appear only if custom selected)
          if (_isCustom)
            _CustomRangeEditors(
              unit: unit,
              from: rangeFilter.selection.customFrom ?? 0,
              to: rangeFilter.selection.customTo ?? 0,
              onChanged: (from, to) {
                onChanged(
                  rangeFilter.copyWith(selection: RangeSelection.custom(from: from, to: to)),
                );
              },
            ),
        ],
      ),
    );
  }

  String _customSubtitle(RangeFilter rf) {
    final u = rf.unit == RangeUnit.hours ? 'hours' : 'days';
    final f = rf.selection.customFrom ?? 0;
    final t = rf.selection.customTo ?? 0;
    return '$f–$t $u';
  }
}

// class _UnitSwitcher extends StatelessWidget {
//   final RangeUnit unit;
//   final ValueChanged<RangeUnit> onChanged;

//   const _UnitSwitcher({required this.unit, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     final isHours = unit == RangeUnit.hours;
//     return ToggleButtons(
//       borderRadius: BorderRadius.circular(8),
//       isSelected: [isHours, !isHours],
//       onPressed: (i) => onChanged(i == 0 ? RangeUnit.hours : RangeUnit.days),
//       children: const [
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(Icons.alarm),
//               SizedBox(width: 6),
//               Text('HOURS'),
//             ],
//           ),
//         ),
//         Padding(
//           padding: EdgeInsets.symmetric(horizontal: 12),
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(Icons.calendar_month),
//               SizedBox(width: 6),
//               Text('DAYS'),
//             ],
//           ),
//         ),
//       ],
//     );

//   }
// }

class _CustomRangeEditors extends StatefulWidget {
  final RangeUnit unit;
  final int from;
  final int to;
  final void Function(int from, int to) onChanged;

  const _CustomRangeEditors({
    required this.unit,
    required this.from,
    required this.to,
    required this.onChanged,
  });

  @override
  State<_CustomRangeEditors> createState() => _CustomRangeEditorsState();
}

class _CustomRangeEditorsState extends State<_CustomRangeEditors> {
  late final TextEditingController _fromCtrl;
  late final TextEditingController _toCtrl;

  @override
  void initState() {
    super.initState();
    _fromCtrl = TextEditingController(text: widget.from.toString());
    _toCtrl = TextEditingController(text: widget.to.toString());
  }

  @override
  void didUpdateWidget(covariant _CustomRangeEditors oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.from != widget.from) _fromCtrl.text = widget.from.toString();
    if (oldWidget.to != widget.to) _toCtrl.text = widget.to.toString();
  }

  @override
  void dispose() {
    _fromCtrl.dispose();
    _toCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final unitLabel = widget.unit == RangeUnit.hours ? 'hours' : 'days';

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _fromCtrl,
              decoration: InputDecoration(
                labelText: 'From ($unitLabel)',
                helperText: 'Minimum 0',
              ),
              keyboardType: TextInputType.number,
              onChanged: (v) {
                final f = int.tryParse(v) ?? 0;
                final t = int.tryParse(_toCtrl.text) ?? f;
                widget.onChanged(f, t >= f ? t : f);
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _toCtrl,
              decoration: InputDecoration(
                labelText: 'To ($unitLabel)',
                helperText: 'Must be ≥ From',
              ),
              keyboardType: TextInputType.number,
              onChanged: (v) {
                final t = int.tryParse(v) ?? 0;
                final f = int.tryParse(_fromCtrl.text) ?? 0;
                widget.onChanged(f, t >= f ? t : f);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DateRangeFilterWidget extends StatelessWidget {
  final String label;
  final DateRangeFilter dateFilter;
  final ValueChanged<DateRangeFilter> onChanged;

  const DateRangeFilterWidget({
    super.key,
    required this.label,
    required this.dateFilter,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.titleMedium),
        Wrap(
          spacing: 8,
          children: dateFilter.presets
              .map((preset) => ChoiceChip(
                    label: Text(preset.label),
                    selected: dateFilter.selection.presetLabel == preset.label,
                    onSelected: (_) {
                      final from = preset.getStartDate();
                      final to = today;
                      onChanged(DateRangeFilter(
                        selection: DateRangeSelection.custom(from: from, to: to),
                        presets: dateFilter.presets,
                      ));
                    },
                  ))
              .toList(),
        ),
        const SizedBox(height: 12),
        if (dateFilter.selection.isCustom)
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: TextEditingController(text: dateFilter.selection.from?.toString().split(' ').first ?? ''),
                  decoration: const InputDecoration(labelText: 'From Date'),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: dateFilter.selection.from ?? today,
                      firstDate: DateTime(2020),
                      lastDate: today,
                    );
                    if (picked != null) {
                      onChanged(DateRangeFilter(
                        selection: DateRangeSelection.custom(
                          from: picked,
                          to: dateFilter.selection.to ?? today,
                        ),
                        presets: dateFilter.presets,
                      ));
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: TextEditingController(text: dateFilter.selection.to?.toString().split(' ').first ?? ''),
                  decoration: const InputDecoration(labelText: 'To Date'),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: dateFilter.selection.to ?? today,
                      firstDate: DateTime(2020),
                      lastDate: today,
                    );
                    if (picked != null) {
                      onChanged(DateRangeFilter(
                        selection: DateRangeSelection.custom(
                          from: dateFilter.selection.from ?? today,
                          to: picked,
                        ),
                        presets: dateFilter.presets,
                      ));
                    }
                  },
                ),
              ),
            ],
          ),
        TextButton(
          onPressed: () => onChanged(DateRangeFilter(
            selection: DateRangeSelection.custom(from: today, to: today),
            presets: dateFilter.presets,
          )),
          child: const Text('Custom Date Range'),
        ),
      ],
    );
  }
}

// class DelayedByMultiSelectWidget extends StatelessWidget {
//   final List<CheckboxData> selectedList;
//   final ValueChanged<List<CheckboxData>> onChanged;

//   const DelayedByMultiSelectWidget({
//     super.key,
//     required this.selectedList,
//     required this.onChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
//       customStatusExtractor: (state) => state.filterStatus,
//       onSuccess: (context, state) {
//         // final dataList = state.filterModel?.categoryFilters ?? [];
//         final dataList = [
//           // TicketDelayedBy(id: 1, label: 'Flagged', count: 0),
//           // TicketDelayedBy(id: 2, label: 'Open', count: 12),
//           // TicketDelayedBy(id: 2, label: 'ETA Expired', count: 4),
//         ];
//         return MultiSelectWidget(
//           checkboxDataList: dataList
//               .map((e) => CheckboxData2(
//                   label: e.label,
//                   count: e.count,
//                   isChecked: selectedList.any((s) => s.label == e.label)))
//               .toList(),
//           onChanged: (label, checked) {
//             final updated = List<CheckboxData>.from(selectedList);
//             checked
//                 ? updated.add(CheckboxData(label: label, isChecked: true))
//                 : updated.removeWhere((e) => e.label == label);
//             onChanged(updated);
//           },
//         );
//       },
//     );
//   }
// }
