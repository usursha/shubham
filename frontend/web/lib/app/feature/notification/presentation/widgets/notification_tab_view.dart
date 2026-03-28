import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/utils/colors.dart';
import 'package:flutter_framework/app/core/utils/text_style.dart';
import 'package:intl/intl.dart';
import 'package:ops360/Common_Widgets/loaders.dart';
import 'package:ops360/Common_Widgets/no_data_found_widget.dart';
import 'package:ops360/app/feature/notification/domain/entities/cm_notification.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/model/notification_group.dart';
import 'package:ops360/app/feature/notification/presentation/bloc/notification/notification_bloc.dart';
import 'package:ops360/app/feature/notification/presentation/widgets/notification_item.dart';

class NotificationTabView extends StatefulWidget {
  const NotificationTabView({super.key});

  @override
  State<NotificationTabView> createState() => _NotificationTabViewState();
}

class _NotificationTabViewState extends State<NotificationTabView> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isNearBottom && _canLoadMore) {
      context.read<NotificationBloc>().add(
            const GetNotificationsEvent(isLoadMore: true),
          );
    }
  }

  bool get _isNearBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  bool get _canLoadMore {
    final state = context.read<NotificationBloc>().state;
    return state.hasMoreData && state.loadingStatus != BlocStatus.loading;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationBloc, NotificationState>(
      builder: (context, state) {
        return RefreshIndicator(
          color: ColorWrapper.activeBackgroundColor,
          backgroundColor: ColorWrapper.whiteColor,
          onRefresh: () async {
            context.read<NotificationBloc>().add(
                  const GetNotificationsEvent(isRefresh: true),
                );
          },
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Error handling
              if (state.error != null && state.notifications.isEmpty) _buildErrorSliver(state.error!),

              // Empty state
              if (state.loadingStatus == BlocStatus.success && state.notifications.isEmpty) _buildEmptySliver(),

              // Notification list
              if (state.notifications.isNotEmpty) _buildNotificationSliver(state.notifications),

              // Loading indicator
              if (state.loadingStatus == BlocStatus.loading) _buildLoadingSliver(),

              // Load more indicator
              if (state.hasMoreData && state.notifications.isNotEmpty && state.loadingStatus != BlocStatus.loading) _buildLoadMoreSliver(),

              // End of list indicator
              if (!state.hasMoreData && state.notifications.isNotEmpty) _buildEndOfListSliver(),
            ],
          ),
        );
      },
    );
  }

  List<NotificationGroup> _groupNotificationsByDate(List<CMNotification> notifications) {
    final Map<String, List<CMNotification>> groupedMap = {};
    final now = DateTime.now();

    final todayStart = DateTime(now.year, now.month, now.day);
    final yesterdayStart = todayStart.subtract(const Duration(days: 1));

    for (final notification in notifications) {
      final notificationDate = notification.createdAt.toLocal();

      final notificationDateOnly = DateTime(notificationDate.year, notificationDate.month, notificationDate.day);

      String dateKey;
      String dateLabel;

      if (notificationDateOnly.isAtSameMomentAs(todayStart)) {
        dateKey = 'today';
        dateLabel = 'Today | ${_formatDate(notificationDate)}';
      } else if (notificationDateOnly.isAtSameMomentAs(yesterdayStart)) {
        dateKey = 'yesterday';
        dateLabel = 'Yesterday | ${_formatDate(notificationDate)}';
      } else {
        dateKey = _formatDateKey(notificationDate);
        dateLabel = _formatDate(notificationDate);
      }

      groupedMap.putIfAbsent(dateKey, () => []);
      groupedMap[dateKey]!.add(notification);
    }

    final groups = groupedMap.entries.map((entry) {
      String finalLabel;
      if (entry.key == 'today') {
        finalLabel = 'Today | ${_formatDate(now)}';
      } else if (entry.key == 'yesterday') {
        finalLabel = 'Yesterday | ${_formatDate(now.subtract(const Duration(days: 1)))}';
      } else {
        finalLabel = _formatDate(entry.value.first.createdAt.toLocal());
      }

      return NotificationGroup(
        dateLabel: finalLabel,
        notifications: entry.value,
      );
    }).toList();

    groups.sort((a, b) {
      final aDate = a.notifications.first.createdAt;
      final bDate = b.notifications.first.createdAt;
      return bDate.compareTo(aDate);
    });

    return groups;
  }

  String _formatDate(DateTime date) {
    return DateFormat('d MMM yyyy').format(date);
  }

  String _formatDateKey(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  Widget _buildNotificationSliver(List<CMNotification> notifications) {
    final groupedNotifications = _groupNotificationsByDate(notifications);

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          int currentIndex = 0;

          for (int groupIndex = 0; groupIndex < groupedNotifications.length; groupIndex++) {
            final group = groupedNotifications[groupIndex];

            if (index == currentIndex) {
              return _buildDateHeader(group.dateLabel);
            }
            currentIndex++;

            if (index < currentIndex + group.notifications.length) {
              final notificationIndex = index - currentIndex;
              final notification = group.notifications[notificationIndex];

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: NotificationCard(
                  notification: notification,
                ),
              );
            }

            currentIndex += group.notifications.length;
          }

          return const SizedBox.shrink();
        },
        childCount: _getTotalItemCount(groupedNotifications),
      ),
    );
  }

  int _getTotalItemCount(List<NotificationGroup> groups) {
    return groups.fold<int>(0, (total, group) => total + 1 + group.notifications.length);
  }

  Widget _buildDateHeader(String dateLabel) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(right: 16, top: 16, bottom: 8),
      child: Text(
        dateLabel,
        style: TextStyleWrapper.textStyle600(fontSize: 16, color: ColorWrapper.onLayerPrimary),
      ),
    );
  }

  Widget _buildLoadingSliver() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(20),
        child: const Center(
          child: SmallCircularLoader(),
        ),
      ),
    );
  }

  Widget _buildLoadMoreSliver() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: const Center(
          child: SmallCircularLoader(),
        ),
      ),
    );
  }

  Widget _buildErrorSliver(String error) {
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const NoDataFoundWidget(),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () {
                context.read<NotificationBloc>().add(
                      const GetNotificationsEvent(isRefresh: true),
                    );
              },
              child: const Text('Try Again', style: TextStyle(color: ColorWrapper.activeBackgroundColor)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptySliver() {
    return SliverFillRemaining(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.notifications_off_outlined,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No Notifications',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'You\'re all caught up! Check back later for new notifications.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey.shade500,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEndOfListSliver() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              Container(
                height: 2,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'You\'ve reached the end',
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
