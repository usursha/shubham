part of 'notification_bloc.dart';

class NotificationState extends StateWrapper {
  final List<CMNotification> notifications;
  final List<String> searchSuggestions;
  final NotificationFilters? notificationFilters;
  final BlocStatus loadingStatus;
  final BlocStatus filterStatus;
  final BlocStatus searchStatus;
  final String? error;
  final int totalRecords;
  final bool hasMoreData;
  final NotificationFilterSelection filterSelection;
  final NotificationCount? notificationCount;
  final BlocStatus countLoadingStatus;

  const NotificationState({
    this.notifications = const [],
    this.searchSuggestions = const [],
    this.notificationFilters,
    this.loadingStatus = BlocStatus.initial,
    this.filterStatus = BlocStatus.initial,
    this.searchStatus = BlocStatus.initial,
    this.error,
    this.totalRecords = 0,
    this.hasMoreData = true,
    this.filterSelection = const NotificationFilterSelection(),
    this.notificationCount,
    this.countLoadingStatus = BlocStatus.initial,
  });

  NotificationState copyWith({
    List<CMNotification>? notifications,
    List<String>? searchSuggestions,
    NotificationFilters? notificationFilters,
    BlocStatus? loadingStatus,
    BlocStatus? filterStatus,
    BlocStatus? searchStatus,
    String? error,
    int? totalRecords,
    bool? hasMoreData,
    NotificationFilterSelection? filterSelection,
    NotificationCount? notificationCount,
    BlocStatus? countLoadingStatus,
  }) {
    return NotificationState(
      notifications: notifications ?? this.notifications,
      searchSuggestions: searchSuggestions ?? this.searchSuggestions,
      notificationFilters: notificationFilters ?? this.notificationFilters,
      loadingStatus: loadingStatus ?? this.loadingStatus,
      filterStatus: filterStatus ?? this.filterStatus,
      searchStatus: searchStatus ?? this.searchStatus,
      error: error ?? this.error,
      totalRecords: totalRecords ?? this.totalRecords,
      hasMoreData: hasMoreData ?? this.hasMoreData,
      filterSelection: filterSelection ?? this.filterSelection,
      notificationCount: notificationCount ?? this.notificationCount,
      countLoadingStatus: countLoadingStatus ?? this.countLoadingStatus,
    );
  }

  @override
  List<Object?> get props => [
        notifications,
        searchSuggestions,
        notificationFilters,
        loadingStatus,
        filterStatus,
        searchStatus,
        error,
        totalRecords,
        hasMoreData,
        filterSelection,
        notificationCount,
        countLoadingStatus,
      ];
}
