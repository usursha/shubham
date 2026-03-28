import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/core/use_case/use_case.dart';
import 'package:ops360/app/feature/profile/domain/entities/profile_entity.dart';
import 'package:ops360/app/feature/profile/domain/repositories/profile_repository.dart';

class ProfileUc
    extends UseCase<Either<Failure, ProfileEntity>, UseCaseRequestModel> {
  ProfileRepository profileRepo;
  ProfileUc({required this.profileRepo});

  @override
  Future<Either<Failure, ProfileEntity>> call({
    required UseCaseRequestModel params,
  }) {
    var response = profileRepo.getProfileData(useCaseRequestModel: params);
    return response;
  }
}
