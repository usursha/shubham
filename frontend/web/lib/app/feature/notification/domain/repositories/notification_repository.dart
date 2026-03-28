import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/notification/domain/entities/cm_notification.dart';
import 'package:ops360/app/feature/notification/domain/entities/notification_count.dart';
import 'package:ops360/app/feature/notification/domain/entities/notification_filters.dart';

abstract class NotificationRepository {
  Future<Either<Failure, Tuple2<int, List<CMNotification>>>> getNotifications({required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, NotificationCount>> getNotificationCount({required UseCaseRequestModel useCaseRequestModel});

  Future<Either<Failure, List<String>>> getNotificationSearchSuggestions({
    required UseCaseRequestModel useCaseRequestModel,
  });

  Future<Either<Failure, NotificationFilters>> getNotificationFilters({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
