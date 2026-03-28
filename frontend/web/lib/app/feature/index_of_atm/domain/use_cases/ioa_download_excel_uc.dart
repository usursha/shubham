import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:ops360/app/feature/index_of_atm/domain/repositories/index_of_atm_repo.dart';
import 'package:ops360/commons/download_file/download_file_entity.dart';

class IOADownloadExcelUC extends UseCase<Either<Failure, DownloadFileEntity>, UseCaseRequestModel> {
  IndexOfAtmRepo indexOfAtmRepo;
  IOADownloadExcelUC({required this.indexOfAtmRepo});

  @override
  Future<Either<Failure, DownloadFileEntity>> call({required UseCaseRequestModel params}) {
    var response = indexOfAtmRepo.getExcelData(useCaseRequestModel: params);
    return response;
  }
}
