import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/notification/domain/repositories/notification_repository.dart';

class GetNotificationSearchSuggestionsUc extends UseCase<Either<Failure, List<String>>, UseCaseRequestModel> {
  final NotificationRepository repository;

  GetNotificationSearchSuggestionsUc({required this.repository});

  @override
  Future<Either<Failure, List<String>>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getNotificationSearchSuggestions(useCaseRequestModel: params);
  }
}
