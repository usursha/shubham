import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ops360/Data/Local/shared_preference.dart';
import 'package:ops360/Data/Remote/app_exception.dart';
import 'package:ops360/View/Auth/constants/constants.dart';
import 'package:ops360/View/Auth/onboarding/controllers/auth_states.dart';
import 'package:ops360/View/Auth/onboarding/models/auth_response.dart';
import 'package:ops360/View/Auth/onboarding/repositories/auth_repository.dart';
import 'package:ops360/View/Auth/onboarding/validators/auth_validator.dart';

final authProvider = StateNotifierProvider<AuthController, AuthBaseState>(
    (ref) => AuthController());
final postVerificationProvider = StateProvider<bool>((ref) => false);

class AuthController extends StateNotifier<AuthBaseState> {
  final IAuthRepository _authRepository;

  AuthController()
      : _authRepository = AuthRepository(),
        super(const AuthIdleState());

  Future<void> authByPassword(String? username, String? password,
      {String? captcha}) async {
    try {
      print('AuthValidator.validateLoginCredentials');
      AuthValidator.validateLoginCredentials(username, password,
          captcha: captcha);
      print('AuthValidator.validateLoginCredentials passed');
      state = AuthInProgressState(username!, password!);

      AuthResponse response = await _authRepository
          .authByPassword(username, password, captcha: captcha);

      state = AuthSuccessState(username, password, response);
    } on ResultException catch (e) {
      state = AuthErrorState(username!, password!, e);
    } on ValidationError catch (e) {
      state = ValidationErrorState(username!, password!,
          ResultException(e.message), errorCompMappings[e.code]!);
    }
  }

  Future<void> finalizeAuthProcess(AuthResponse response) async {
    await SharedPrefUtils.saveString('access_token', response.accessToken);
    await SharedPrefUtils.saveString('user', response.user.toRawJson());
    await SharedPrefUtils.saveBool('logged_in', true);

    state = const AuthProcessFinalizationSuccessState();
  }
}
