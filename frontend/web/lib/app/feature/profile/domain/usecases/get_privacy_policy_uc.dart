import 'package:dartz/dartz.dart';
import 'package:flutter_framework/app/core/errors/failure.dart';

import '../entities/privacy_policy.dart';
import '../repositories/profile_repository.dart';

class GetPrivacyPolicyUc {
  ProfileRepository loginRepository;
  GetPrivacyPolicyUc({required this.loginRepository});

  Future<Either<Failure, PrivacyPolicy>> call() {
    var response = loginRepository.getPrivacyPolicy();
    return response;
  }
}
