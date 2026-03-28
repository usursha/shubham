import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_image_remark_model.dart';
import 'package:ops360/app/feature/atm_details/domain/repository/atm_details_repository.dart';

class GetADGalleryImageDetailsRemarksDatesUC
    extends UseCase<Either<Failure, List<ADGImageRemarkModel>>, UseCaseRequestModel> {
  AtmDetailsRepository atmDetailsRepo;
  GetADGalleryImageDetailsRemarksDatesUC({required this.atmDetailsRepo});

  @override
  Future<Either<Failure, List<ADGImageRemarkModel>>> call({
    required UseCaseRequestModel params,
  }) {
    var response = atmDetailsRepo.getGalleryImageDetailsRemarkDates(useCaseRequestModel: params);
    return response;
  }
}
