import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:flutter_framework/app/feature/date_range_picker_wrapper/seperate_date_range_picker_wrapper.dart';
import 'package:flutter_framework/app/feature/radio_button_wrapper/radio_button_wrapper.dart';
import 'package:flutter_framework/app/feature/text_field_wrapper/text_field_wrapper.dart';
import 'package:ops360/Common_Widgets/filter_widgets/filter_card_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/models/filter_models.dart';
import 'package:ops360/Common_Widgets/filter_widgets/multi_select_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/radio_button_widget.dart';
import 'package:ops360/Common_Widgets/filter_widgets/sort_by_widget.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_filter_vars.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_bloc.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_event.dart';
import 'package:ops360/app/feature/atm_details/presentation/bloc/atm_details/atm_details_state.dart';
import 'package:ops360/commons/extensions/date_extensions.dart';
import 'package:sized_context/sized_context.dart';

/// ADG = ATM details Gallery
class AtmDetailsGalleryFilterDialog extends StatefulWidget {
  final ADGFilterVars filterVarsTemp;
  const AtmDetailsGalleryFilterDialog({super.key, required this.filterVarsTemp});

  @override
  State<AtmDetailsGalleryFilterDialog> createState() => _AtmDetailsGalleryFilterDialogState();
}

class _AtmDetailsGalleryFilterDialogState extends State<AtmDetailsGalleryFilterDialog> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
          label: "Ticket Type",
          widget: AtmDetailsTicketTypeWidget(
            selectedTicketType: widget.filterVarsTemp.selectedTicketType,
            onTap: (val) {
              setState(() {
                widget.filterVarsTemp.selectedTicketType = val;
              });
            },
          )),
      FilterModel(
          label: "Status",
          count: widget.filterVarsTemp.selectedStatusList.length,
          widget: AtmDetailsStatusWidget(
            selectedStatusList: widget.filterVarsTemp.selectedStatusList,
            onChanged: (String bankLabel, bool isSelected) {
              setState(() {
                if (isSelected) {
                  // If selected, add it to the list if it's not already there
                  if (!widget.filterVarsTemp.selectedStatusList.contains(bankLabel)) {
                    widget.filterVarsTemp.selectedStatusList.add(bankLabel);
                  }
                } else {
                  // If deselected, remove it from the list
                  widget.filterVarsTemp.selectedStatusList.remove(bankLabel);
                }
              });
            },
          )),
      FilterModel(
          label: "Creation Date",
          widget: AtmDetailsCreationDateWidget(
            selectedCreationDate: widget.filterVarsTemp.selectedDate,
            initialStartDate: widget.filterVarsTemp.selectedStartDate,
            initialEndDate: widget.filterVarsTemp.selectedEndDate,
            onChange: (start, end) {
              print("start Date changed $start");
              print("End Date changed $end");
              setState(() {
                widget.filterVarsTemp.selectedStartDate = start;
                widget.filterVarsTemp.selectedEndDate = end;
              });
            },
            onTap: (value) {
              String dateRangeKey = "Date Range";

              setState(() {
                widget.filterVarsTemp.selectedDate = value;
                if (value != dateRangeKey) {
                  widget.filterVarsTemp.selectedStartDate = null;
                  widget.filterVarsTemp.selectedEndDate = null;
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
              context.read<AtmDetailsBloc>().add(SelectGalleryFilterEvent(widget.filterVarsTemp.copyWith()));
              context.read<AtmDetailsBloc>().add(GetADGalleryImageListEvent());

              Navigator.of(context).pop();
            },
            onClearTap: () {
              setState(() {
                widget.filterVarsTemp.clear();
                widget.filterVarsTemp.selectedTicketType =
                    context.read<AtmDetailsBloc>().state.galleryFilterModel!.ticketType.first.ticketType;
                selectedFilterTab.value = 0;
              });
            },
          );
        });
  }
}

class AtmDetailsCreationDateWidget<T> extends StatelessWidget {
  final String selectedCreationDate;
  final dynamic Function(dynamic value) onTap;
  final dynamic Function(DateTime? start, DateTime? end) onChange;
  final DateTime? initialStartDate;
  final DateTime? initialEndDate;
  AtmDetailsCreationDateWidget(
      {super.key,
      required this.selectedCreationDate,
      required this.onTap,
      required this.onChange,
      this.initialStartDate,
      this.initialEndDate});

  final fromController = TextEditingController();
  final toController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      // bloc: ,
      customStatusExtractor: (state) => state.galleryFilterStatus,
      onSuccess: (context, state) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: state.galleryFilterModel!.createdDate.length + 1,
          itemBuilder: (context, index) {
            String dateRangeKey = "Date Range";
            "APCN03620";
            if (index == state.galleryFilterModel!.createdDate.length) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    RadioButtonWrapper(
                      title: dateRangeKey,
                      value: dateRangeKey,
                      groupValue: selectedCreationDate,
                      onTap: onTap,
                    ),
                    if (selectedCreationDate == dateRangeKey)
                      SeparateDateRangePickerWrapper(
                        startLabel: "From",
                        endLabel: "To",
                        onChange: onChange,
                        minDate: DateTime(2020),
                        maxDate: DateTime(2030),
                        enablePastDate: true,
                        initialStartDate: initialStartDate,
                        initialEndDate: initialEndDate,
                        boxWidth: 192, //  optional, width of each date box
                      ),
                  ],
                ),
              );
            }

            final item = state.galleryFilterModel!.createdDate[index];
            return Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                children: [
                  Expanded(
                    child: RadioButtonWrapper(
                      title: item.dateString,
                      value: item.dateString,
                      groupValue: selectedCreationDate,
                      onTap: onTap,
                    ),
                  ),
                  if (item.count >= 0)
                    Text(
                      "${item.count}",
                      style: TextStyleWrapper.textStyle400(color: ColorWrapper.onLayerSecondary, fontSize: 14),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class AtmDetailsStatusWidget extends StatelessWidget {
  final List<String> selectedStatusList;
  final void Function(String label, bool isChecked) onChanged;
  const AtmDetailsStatusWidget({super.key, required this.selectedStatusList, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.galleryFilterStatus,
      onSuccess: (context, state) {
        return MultiSelectWidget(
          checkboxDataList: state.galleryFilterModel!.status
              .map((e) =>
                  CheckboxData2(isChecked: selectedStatusList.contains(e.status), label: e.status, count: e.count))
              .toList(),
          onChanged: onChanged,
        );
      },
    );
  }
}

class AtmDetailsTicketTypeWidget extends StatelessWidget {
  final String selectedTicketType;
  final dynamic Function(dynamic) onTap;
  const AtmDetailsTicketTypeWidget({super.key, required this.selectedTicketType, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<AtmDetailsBloc, AtmDetailsState>(
      customStatusExtractor: (state) => state.galleryFilterStatus,
      onSuccess: (context, state) {
        return RadioButtonWidget(
          dataList: state.galleryFilterModel!.ticketType
              .map((e) => RadioButtonData(value: e.ticketType, filterData: e.ticketType, count: e.count))
              .toList(),
          selected: selectedTicketType,
          onTap: onTap,
        );
      },
    );
  }
}
