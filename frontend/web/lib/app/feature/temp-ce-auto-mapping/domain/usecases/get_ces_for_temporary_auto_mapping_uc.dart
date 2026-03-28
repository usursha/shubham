import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_ce.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/repositories/temporary_auto_mapping_repository.dart';

class GetCEsForTemporaryAutoMappingUc extends UseCase<Either<Failure, List<TemporaryAutoMappingCE>>, UseCaseRequestModel> {
  final TemporaryAutoMappingRepository repository;

  GetCEsForTemporaryAutoMappingUc({required this.repository});

  @override
  Future<Either<Failure, List<TemporaryAutoMappingCE>>> call({
    required UseCaseRequestModel params,
  }) {
    return repository.getCEsForTemporaryCEAutoMapping(useCaseRequestModel: params);
  }
}
