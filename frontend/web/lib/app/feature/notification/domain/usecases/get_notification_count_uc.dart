import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/notification/domain/entities/notification_count.dart';
import 'package:ops360/app/feature/notification/domain/repositories/notification_repository.dart';

class GetNotificationCountUc extends UseCase<Either<Failure, NotificationCount>, UseCaseRequestModel> {
  final NotificationRepository repository;

  GetNotificationCountUc({required this.repository});

  @override
  Future<Either<Failure, NotificationCount>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getNotificationCount(useCaseRequestModel: params);
  }
}
