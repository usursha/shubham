import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ops360/Data/Remote/app_exception.dart';
import 'package:ops360/View/Auth/constants/constants.dart';
import 'package:ops360/View/Auth/onboarding/controllers/user_verification_states.dart';
import 'package:ops360/View/Auth/onboarding/repositories/user_verification_repository.dart';
import 'package:ops360/View/Auth/onboarding/validators/user_verification_validator.dart';

final userVerificationProvider =
    StateNotifierProvider<UserVerificationStateNotifier, VerificationBaseState>(
        (ref) => UserVerificationStateNotifier());

class UserVerificationStateNotifier
    extends StateNotifier<VerificationBaseState> {
  final IUserVerificationRepository _verificationRepository;

  UserVerificationStateNotifier()
      : _verificationRepository = UserVerificationRepository(),
        super(const VerificationIdleState());

  Future<void> verifyUser(
      String username, String userId, String accessToken, String? token) async {
    try {
      UserVerificationValidator.validateToken(token);

      state = VerificationInProgressState(username, userId, token!);

      bool verified = await _verificationRepository.verifyByToken(
          username, userId, accessToken, token);

      if (verified) {
        state = VerificationSuccessState(username, userId, token);
      }

      state = VerificationErrorState(
          username, userId, token, ResultException('Failed to verify user'));
    } on ResultException catch (e) {
      state = VerificationErrorState(username, userId, token!, e);
    } on ValidationError catch (e) {
      state = ValidationErrorState(username, userId, token,
          ResultException(e.message), errorCompMappings[e.code]!);
    }
  }
}
