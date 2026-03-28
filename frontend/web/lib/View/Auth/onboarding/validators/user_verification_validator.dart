import 'package:ops360/Data/Remote/app_exception.dart';
import 'package:ops360/View/Auth/constants/constants.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class UserVerificationValidator {
  UserVerificationValidator._();

  static void validateToken(String? token) {
    if (token.isNullOrWithoutChars) {
      throw ValidationError(Validations.codeVerificationEmptyToken,
          Validations.msgVerificationEmptyToken);
    }
  }
}
