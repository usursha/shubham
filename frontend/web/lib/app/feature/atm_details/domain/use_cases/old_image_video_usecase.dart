import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/atm_details/domain/entities/photo_video_entity.dart';
import 'package:ops360/app/feature/atm_details/domain/repository/atm_details_repository.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/atm_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/ce_list_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/entities/submit_ce_mapping_entity.dart';
import 'package:ops360/app/feature/ce_mapping/domain/repository/ce_mapping_repository.dart';

class OldImageVideoUseCase
    extends UseCase<Either<Failure, PhotoVideoEntity>, UseCaseRequestModel> {
  AtmDetailsRepository atmDetailsRepository;
  OldImageVideoUseCase({required this.atmDetailsRepository});

  @override
  Future<Either<Failure, PhotoVideoEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmDetailsRepository.photoVideoDataLoad(
      useCaseRequestModel: params,
    );
    return response;
  }
}
