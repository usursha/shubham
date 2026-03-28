import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/notification/domain/entities/cm_notification.dart';
import 'package:ops360/app/feature/notification/domain/repositories/notification_repository.dart';

class GetNotificationUC extends UseCase<Either<Failure, Tuple2<int, List<CMNotification>>>, UseCaseRequestModel> {
  final NotificationRepository repository;

  GetNotificationUC({required this.repository});

  @override
  Future<Either<Failure, Tuple2<int, List<CMNotification>>>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getNotifications(useCaseRequestModel: params);
  }
}
