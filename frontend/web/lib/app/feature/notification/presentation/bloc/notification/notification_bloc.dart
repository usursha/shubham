import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/bloc_helpers/state_wrapper.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/index_of_atm/presentation/bloc/index_of_atm/index_of_atm_bloc.dart';
import 'package:ops360/app/feature/notification/domain/entities/cm_notification.dart';

import '../../../domain/entities/notification_count.dart';
import '../../../domain/entities/notification_filters.dart';
import '../../../domain/usecases/get_notification_count_uc.dart';
import '../../../domain/usecases/get_notification_filters_uc.dart';
import '../../../domain/usecases/get_notification_search_suggestions_uc.dart';
import '../../../domain/usecases/get_notification_uc.dart';
import '../model/notification_filter_selection.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotificationUC getNotificationUC;
  final GetNotificationCountUc getNotificationCountUc;
  final GetNotificationFiltersUc getNotificationFiltersUc;
  final GetNotificationSearchSuggestionsUc getNotificationSearchSuggestionsUc;

  NotificationBloc({
    required this.getNotificationUC,
    required this.getNotificationCountUc,
    required this.getNotificationFiltersUc,
    required this.getNotificationSearchSuggestionsUc,
  }) : super(const NotificationState()) {
    on<GetNotificationsEvent>(_onGetNotifications);
    on<GetNotificationCountEvent>(_onGetNotificationCount);
    on<GetNotificationFiltersEvent>(_onGetNotificationFilters);
    on<GetNotificationSearchSuggestionsEvent>(_onGetNotificationSearchSuggestions);
    on<UpdateFilterSelectionEvent>(_onUpdateFilterSelection);
    on<ClearErrorEvent>(_onClearError);
    on<ResetNotificationStateEvent>(_onResetNotificationState);
  }

  Future<void> _onGetNotifications(
    GetNotificationsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    // try {
    // Handle refresh
    if (event.isRefresh) {
      final updatedSelection = state.filterSelection.copyWith(currentPage: 1);
      emit(state.copyWith(
        filterSelection: updatedSelection,
        loadingStatus: BlocStatus.loading,
        notifications: [],
        hasMoreData: true,
      ));
    }
    // Handle load more
    else if (event.isLoadMore) {
      if (!state.hasMoreData || state.loadingStatus == BlocStatus.loading) return;

      final updatedSelection = state.filterSelection.copyWith(
        currentPage: state.filterSelection.currentPage + 1,
      );
      emit(state.copyWith(
        filterSelection: updatedSelection,
        loadingStatus: BlocStatus.loading,
      ));
    }
    // Handle initial load
    else {
      emit(state.copyWith(loadingStatus: BlocStatus.loading));
    }

    final requestBody = state.filterSelection.toJsonWithPagination();
    final useCaseRequest = UseCaseRequestModel(body: requestBody);

    final result = await getNotificationUC(params: useCaseRequest);

    result.fold(
      (failure) => emit(state.copyWith(
        loadingStatus: BlocStatus.error,
        error: failure.message,
      )),
      (data) {
        final totalRecords = data.value1;
        final newNotifications = data.value2;

        List<CMNotification> updatedNotifications;
        if (event.isRefresh || (!event.isLoadMore && !event.isRefresh)) {
          updatedNotifications = newNotifications;
        } else {
          updatedNotifications = [...state.notifications, ...newNotifications];
        }

        final hasMoreData = updatedNotifications.length < totalRecords;

        emit(state.copyWith(
          notifications: updatedNotifications,
          totalRecords: totalRecords,
          hasMoreData: hasMoreData,
          loadingStatus: BlocStatus.success,
          error: null,
        ));
      },
    );
    // } catch (e) {
    //   emit(state.copyWith(
    //     loadingStatus: BlocStatus.error,
    //     error: e.toString(),
    //   ));
    // }
  }

  Future<void> _onGetNotificationCount(
    GetNotificationCountEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      emit(state.copyWith(countLoadingStatus: BlocStatus.loading));

      final useCaseRequest = UseCaseRequestModel(body: {});
      final result = await getNotificationCountUc(params: useCaseRequest);
      result.fold(
        (failure) => emit(state.copyWith(
          countLoadingStatus: BlocStatus.error,
          error: failure.message,
        )),
        (notificationCount) {
          print('GET NOTIFICATIONS CALL ${notificationCount}');

          emit(state.copyWith(
            notificationCount: notificationCount,
            countLoadingStatus: BlocStatus.success,
          ));
        },
      );
    } catch (e) {
      print('ERROR IN THE EVENT : $e');
      emit(state.copyWith(
        countLoadingStatus: BlocStatus.error,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onGetNotificationFilters(
    GetNotificationFiltersEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      emit(state.copyWith(filterStatus: BlocStatus.loading));

      final useCaseRequest = UseCaseRequestModel(body: {});
      final result = await getNotificationFiltersUc(params: useCaseRequest);

      result.fold(
        (failure) => emit(state.copyWith(
          filterStatus: BlocStatus.error,
          error: failure.message,
        )),
        (notificationFilters) => emit(state.copyWith(
          notificationFilters: notificationFilters,
          filterStatus: BlocStatus.success,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        filterStatus: BlocStatus.error,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onGetNotificationSearchSuggestions(
    GetNotificationSearchSuggestionsEvent event,
    Emitter<NotificationState> emit,
  ) async {
    try {
      emit(state.copyWith(searchStatus: BlocStatus.loading));

      final useCaseRequest = UseCaseRequestModel(body: state.filterSelection.toJsonWithoutPagination());
      final result = await getNotificationSearchSuggestionsUc(params: useCaseRequest);

      result.fold(
        (failure) => emit(state.copyWith(
          searchStatus: BlocStatus.error,
          error: failure.message,
        )),
        (suggestions) => emit(state.copyWith(
          searchSuggestions: suggestions,
          searchStatus: BlocStatus.success,
        )),
      );
    } catch (e) {
      emit(state.copyWith(
        searchStatus: BlocStatus.error,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onUpdateFilterSelection(
    UpdateFilterSelectionEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(state.copyWith(filterSelection: event.filterSelection));
    print('Selected FIlters :::::::::::::::::: ${state.filterSelection}');
  }

  Future<void> _onClearError(
    ClearErrorEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(state.copyWith(error: null));
  }

  Future<void> _onResetNotificationState(
    ResetNotificationStateEvent event,
    Emitter<NotificationState> emit,
  ) async {
    emit(const NotificationState());
  }
}
