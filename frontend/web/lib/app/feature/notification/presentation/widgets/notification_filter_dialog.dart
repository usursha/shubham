// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/bloc_helpers/bloc_builder_wrapper.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/creation_date_filter.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/model/notification_filter_selection.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/notification/notification_bloc.dart';
import 'package:ops360/app/feature/notification/presentation/widgets/typed_creation_date_widget.dart';

import '../../../../../Common_Widgets/filter_widgets/filter_card_widget.dart';
import '../../../../../Common_Widgets/filter_widgets/models/filter_models.dart';
import '../../../../../Common_Widgets/filter_widgets/sort_by_widget.dart';

class NotificationFilterDialog extends StatefulWidget {
  NotificationFilterSelection filterVarsTemp;

  NotificationFilterDialog({
    super.key,
    required this.filterVarsTemp,
  });

  @override
  State<NotificationFilterDialog> createState() => NotificationFilterDialogState();
}

class NotificationFilterDialogState extends State<NotificationFilterDialog> {
  final ValueNotifier<int> selectedFilterTab = ValueNotifier(0);

  @override
  Widget build(BuildContext context) {
    final List<FilterModel> widgets = [
      FilterModel(
        label: "Sort",
        widget: NotificationSortWidget(
          selectedSortId: widget.filterVarsTemp.sortOption?.sortId ?? 0,
          onTap: (val) {
            final option = context.read<NotificationBloc>().state.notificationFilters?.sortOptions.firstWhereOrNull((e) => e.sortId == val);
            final updatedFilters = widget.filterVarsTemp.copyWith(sortOption: option);
            setState(() => widget.filterVarsTemp = updatedFilters);
            context.read<NotificationBloc>().add(UpdateFilterSelectionEvent(filterSelection: updatedFilters));
          },
        ),
      ),
      FilterModel(
        label: "Creation Date",
        widget: BlocBuilder<NotificationBloc, NotificationState>(
          builder: (context, state) {
            return TypedCreationDateWidget(
              creationDate: widget.filterVarsTemp.creationDateOption,
              creationDateFrom: widget.filterVarsTemp.creationDateFrom,
              creationDateTo: widget.filterVarsTemp.creationDateTo,
              options: state.notificationFilters?.creationDateOptions ?? [],
              onSelection: (creationDate, from, to) {
                print('CREATING DATE :: ${creationDate}');
                final updatedFilters = widget.filterVarsTemp.copyWith(
                  creationDate: creationDate,
                  creationDateFrom: from,
                  creationDateTo: to,
                );
                setState(() => widget.filterVarsTemp = updatedFilters);
                context.read<NotificationBloc>().add(UpdateFilterSelectionEvent(filterSelection: updatedFilters));
              },
            );
          },
        ),
      ),
    ];

    return ValueListenableBuilder(
      valueListenable: selectedFilterTab,
      builder: (context, value, _) {
        return BlocBuilder<NotificationBloc, NotificationState>(
          buildWhen: (context, state) => false,
          builder: (context, state) {
            return FilterCardWidget(
              filterAppliedCount: widget.filterVarsTemp.activeFilterCount,
              isSelectDisabled: false,
              selectedFilterTab: selectedFilterTab.value,
              onFilterTap: (index) => selectedFilterTab.value = index,
              widgets: widgets,
              onSelectTap: () {
                final update = context.read<NotificationBloc>().state.filterSelection.copyWith(pageSize: 10, currentPage: 1, searchQuery: '');
                context.read<NotificationBloc>()
                  ..add(UpdateFilterSelectionEvent(filterSelection: update))
                  ..add(const GetNotificationSearchSuggestionsEvent())
                  ..add(const GetNotificationsEvent());
                Navigator.of(context).pop();
              },
              onClearTap: () {
                final selection = context.read<NotificationBloc>().state.filterSelection;
                context.read<NotificationBloc>()
                  ..add(UpdateFilterSelectionEvent(filterSelection: NotificationFilterSelection(selectedType: selection.selectedType)))
                  ..add(const GetNotificationSearchSuggestionsEvent())
                  ..add(const GetNotificationsEvent());
                Navigator.of(context).pop();
              },
            );
          },
        );
      },
    );
  }
}

class NotificationSortWidget extends StatelessWidget {
  final int selectedSortId;
  final dynamic Function(dynamic) onTap;
  const NotificationSortWidget({super.key, required this.selectedSortId, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return BlocBuilderWrapper<NotificationBloc, NotificationState>(
      customStatusExtractor: (state) => state.filterStatus,
      onSuccess: (context, state) {
        return SortByWidget(
          sortingDataList: (state.notificationFilters?.sortOptions ?? []).map((e) => SortingData(sortId: e.sortId, filterData: e.sortName)).toList(),
          selectedSortId: selectedSortId,
          onTap: onTap,
        );
      },
    );
  }
}
