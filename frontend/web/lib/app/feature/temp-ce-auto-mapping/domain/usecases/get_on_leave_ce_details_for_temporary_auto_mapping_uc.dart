import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_on_leave_ce.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/repositories/temporary_auto_mapping_repository.dart';

class GetOnLeaveCEDetailsForTemporaryAutoMappingUc extends UseCase<Either<Failure, TemporaryAutoMappingOnLeaveCE>, UseCaseRequestModel> {
  final TemporaryAutoMappingRepository repository;

  GetOnLeaveCEDetailsForTemporaryAutoMappingUc({required this.repository});

  @override
  Future<Either<Failure, TemporaryAutoMappingOnLeaveCE>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getOnLeaveCEDetailsForTemporaryCEAutoMapping(useCaseRequestModel: params);
  }
}
