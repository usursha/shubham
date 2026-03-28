import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/bm_filter_model.dart';
import 'package:ops360/app/feature/bulk_mapping/data/models/un_mapped_atm_model.dart';
import 'package:ops360/app/feature/bulk_mapping/domain/repositories/bulk_mapping_repo.dart';

class BMFilterDataUc extends UseCase<Either<Failure, BmFilterModel>, UseCaseRequestModel> {
  BulkMappingRepo bulkMappingRepo;
  BMFilterDataUc({required this.bulkMappingRepo});

  @override
  Future<Either<Failure, BmFilterModel>> call({
    required UseCaseRequestModel params,
  }) {
    var response = bulkMappingRepo.getFilterData(useCaseRequestModel: params);
    return response;
  }
}
