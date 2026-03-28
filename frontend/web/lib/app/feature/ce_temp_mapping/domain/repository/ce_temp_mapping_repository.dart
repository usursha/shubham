import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';

import '../entities/ce_mapping_details_entity.dart';


abstract class CeTempMappingRepository {

  Future<Either<Failure, CeMappingDetailsEntity>> ceMappingDetailsData({
    required UseCaseRequestModel useCaseRequestModel,
  });

}

