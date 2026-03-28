import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/http_helper/api_response_status_model.dart';
import 'package:flutter_framework/app/core/http_helper/models/request_model.dart';
import 'package:flutter_framework/app/core/http_helper/web_http_client_manager.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/common/api_endpoints.dart';
import 'package:ops360/app/feature/notification/data/models/cm_notification_model.dart';
import 'package:ops360/app/feature/notification/data/models/notification_filters_model.dart';
import 'package:ops360/app/feature/notification/data/models/notification_count_model.dart';
import 'package:ops360/app/feature/notification/domain/entities/notification_count.dart';
import 'package:ops360/app/feature/notification/domain/entities/notification_filters.dart';

import '../../../../core/common/api_header.dart';
import '../../domain/entities/cm_notification.dart';

abstract class NotificationDataSource {
  Future<RequestStatus<Tuple2<int, List<CMNotification>>>> getNotifications({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<NotificationCount>> getNotificationCount({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<RequestStatus<List<String>>> getNotificationSearchSuggestions({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<RequestStatus<NotificationFilters>> getNotificationFilters({
    required UseCaseRequestModel useCaseRequestModel,
  });
}

class NotificationDataSourceImpl implements NotificationDataSource {
  WebHttpClientManager webHttpClientManager;

  NotificationDataSourceImpl({required this.webHttpClientManager});
  @override
  Future<RequestStatus<Tuple2<int, List<CMNotification>>>> getNotifications({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response =
          await webHttpClientManager.postAPI(apiURL: ApiEndpoints.notifications, header: header, body: jsonEncode(useCaseRequestModel.body));
      print("getLanguages ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        final notificationsData = response.body['data'];
        final totalRecords = response.body['pagination']['totalRecords'] ?? 0;

        final notifications = List<CMNotification>.from(notificationsData.map((e) => CMNotificationModel.fromJson(e)));

        return RequestStatus<Tuple2<int, List<CMNotification>>>(RequestStatus.SUCCESS, null, Tuple2(totalRecords, notifications));
      } else {
        return RequestStatus<Tuple2<int, List<CMNotification>>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print("getLanguages $e");
      return RequestStatus<Tuple2<int, List<CMNotification>>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<NotificationCount>> getNotificationCount({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.notificationCounts,
        header: header,
      );
      print("getLanguages ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        final counts = NotificationCountModel.fromJson(response.body);

        return RequestStatus<NotificationCount>(RequestStatus.SUCCESS, null, counts);
      } else {
        return RequestStatus<NotificationCount>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print('ERRORR getNotificationCount $e');
      return RequestStatus<NotificationCount>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<List<String>>> getNotificationSearchSuggestions({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.postAPI(
          apiURL: ApiEndpoints.notificationSearchSuggestions, header: header, body: jsonEncode(useCaseRequestModel.body));
      print("getLanguages ${response.status}");
      if (response.status == APIResponseStatusModel.success) {
        final suggestions = List<String>.from(response.body);

        return RequestStatus<List<String>>(RequestStatus.SUCCESS, null, suggestions);
      } else {
        return RequestStatus<List<String>>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      print('ERRORR getNotificationSearchSuggestions $e');
      return RequestStatus<List<String>>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }

  @override
  Future<RequestStatus<NotificationFilters>> getNotificationFilters({required UseCaseRequestModel useCaseRequestModel}) async {
    try {
      var header = await ApiHeader.getHeader();
      APIResponseStatusModel response = await webHttpClientManager.getAPI(
        apiURL: ApiEndpoints.notificationFilters,
        header: header,
      );

      if (response.status == APIResponseStatusModel.success) {
        final filters = NotificationFiltersModel.fromJson(response.body);

        return RequestStatus<NotificationFilters>(RequestStatus.SUCCESS, null, filters);
      } else {
        return RequestStatus<NotificationFilters>(
          RequestStatus.FAILURE,
          response.message,
          null,
        );
      }
    } catch (e) {
      return RequestStatus<NotificationFilters>(
        RequestStatus.FAILURE,
        "Error: ${e.toString()}",
        null,
      );
    }
  }
}
