import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/notification/domain/entities/notification_filters.dart';
import 'package:ops360/app/feature/notification/domain/repositories/notification_repository.dart';

class GetNotificationFiltersUc extends UseCase<Either<Failure, NotificationFilters>, UseCaseRequestModel> {
  final NotificationRepository repository;

  GetNotificationFiltersUc({required this.repository});

  @override
  Future<Either<Failure, NotificationFilters>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getNotificationFilters(useCaseRequestModel: params);
  }
}
