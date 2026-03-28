part of 'notification_bloc.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();

  @override
  List<Object?> get props => [];
}

class GetNotificationsEvent extends NotificationEvent {
  final bool isRefresh;
  final bool isLoadMore;

  const GetNotificationsEvent({
    this.isRefresh = false,
    this.isLoadMore = false,
  });

  @override
  List<Object?> get props => [isRefresh, isLoadMore];
}

class GetNotificationCountEvent extends NotificationEvent {
  const GetNotificationCountEvent();
}

class GetNotificationFiltersEvent extends NotificationEvent {
  const GetNotificationFiltersEvent();
}

class GetNotificationSearchSuggestionsEvent extends NotificationEvent {
  const GetNotificationSearchSuggestionsEvent();

  @override
  List<Object?> get props => [];
}

class UpdateFilterSelectionEvent extends NotificationEvent {
  final NotificationFilterSelection filterSelection;

  const UpdateFilterSelectionEvent({
    required this.filterSelection,
  });

  @override
  List<Object?> get props => [filterSelection];
}

class ClearErrorEvent extends NotificationEvent {
  const ClearErrorEvent();
}

class ResetNotificationStateEvent extends NotificationEvent {
  const ResetNotificationStateEvent();
}
