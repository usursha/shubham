import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/profile/domain/repositories/profile_repository.dart';

class UploadProfilePicUseCase
    extends UseCase<Either<Failure, bool>, UseCaseRequestModel> {
  ProfileRepository profileRepository;
  UploadProfilePicUseCase({required this.profileRepository});

  @override
  Future<Either<Failure, bool>> call({
    required UseCaseRequestModel params,
  }) {
    var response =
        profileRepository.uploadProfilePic(useCaseRequestModel: params);
    return response;
  }
}
