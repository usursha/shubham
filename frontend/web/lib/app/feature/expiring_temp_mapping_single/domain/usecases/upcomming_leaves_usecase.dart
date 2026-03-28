import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/entities/upcomming_leave_entity.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/domain/repository/temp_mapping_repository.dart';

class UpcommingLeavesUsecase
    extends UseCase<Either<Failure, UpcomingLeaveEntity>, UseCaseRequestModel> {
  UpcommingLeavesUsecase({required this.tempMappingRepository});
  TempMappingRepository tempMappingRepository;

  @override
  Future<Either<Failure, UpcomingLeaveEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = tempMappingRepository.getUpcommingLeaves(
      useCaseRequestModel: params,
    );
    return response;
  }
}