import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/feature/segment_control_wrapper/web_segmented_control_wrapper.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/notification/notification_bloc.dart';

import '../bloc/model/notification_filter_selection.dart';

// Tab bar
class NotificationTypeTabBar extends StatelessWidget {
  const NotificationTypeTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationBloc, NotificationState>(
      buildWhen: (previous, current) =>
          previous.filterSelection.selectedType != current.filterSelection.selectedType || previous.notificationCount != current.notificationCount,
      builder: (context, state) {
        final tabIndex = state.filterSelection.selectedTypeIndex;
        return WebSegmentControlWrapper(
          index: tabIndex,
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 58),
          backgroundColor: ColorWrapper.onLayerInverse,
          enableCount: true,
          onChange: (int? value) {
            if (value != null) {
              final selectedTab = NotificationFilterSelection.getTypeFromIndex(value);
              final update = context
                  .read<NotificationBloc>()
                  .state
                  .filterSelection
                  .copyWith(selectedType: selectedTab, pageSize: 10, currentPage: 1, searchQuery: '');
              context.read<NotificationBloc>()
                ..add(UpdateFilterSelectionEvent(filterSelection: update))
                ..add(const GetNotificationSearchSuggestionsEvent())
                ..add(const GetNotificationsEvent(isRefresh: true));
            }
          },
          children: [
            WebSegmentItem(
              count: state.notificationCount?.all ?? 0,
              isBadge: false,
              title: "All",
            ),
            WebSegmentItem(
              count: state.notificationCount?.tickets ?? 0,
              isBadge: false,
              title: "Tickets",
            ),
            WebSegmentItem(
              count: state.notificationCount?.leaves ?? 0,
              isBadge: false,
              title: "Announcements",
            ),
          ],
        );
      },
    );
  }
}
