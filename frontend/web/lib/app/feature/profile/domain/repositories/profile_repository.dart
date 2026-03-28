import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/feature/profile/domain/entities/privacy_policy.dart';
import 'package:ops360/app/feature/profile/domain/entities/profile_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, PrivacyPolicy>> getPrivacyPolicy();
  Future<Either<Failure, bool>> loginUpdatePassword(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, bool>> updatePassword(
      {required UseCaseRequestModel useCaseRequestModel});
  Future<Either<Failure, ProfileEntity>> getProfileData({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, bool>> uploadProfilePic({
    required UseCaseRequestModel useCaseRequestModel,
  });
  Future<Either<Failure, bool>> deleteProfilePic({
    required UseCaseRequestModel useCaseRequestModel,
  });
}
