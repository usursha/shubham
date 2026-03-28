import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/entities/ce_permanent_mapping_exited_list_entity.dart';
import 'package:ops360/app/feature/ce_permanent_mapping/domain/repositories/ce_permanent_mapping_repo.dart';

class CePermanentMappingExitedListUc extends UseCase<Either<Failure, CePermanentMappingExitedListEntity>, UseCaseRequestModel> {
  CePermanentMappingRepo cePermanentMappingRepo;
  CePermanentMappingExitedListUc({required this.cePermanentMappingRepo});

  @override
  Future<Either<Failure, CePermanentMappingExitedListEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = cePermanentMappingRepo.getExitedCeList(useCaseRequestModel: params);
    return response;
  }
}
