import 'package:ops360/Data/Remote/app_exception.dart';
import 'package:ops360/View/Auth/constants/constants.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';

class AuthValidator {
  AuthValidator._internal();

  static void validateLoginCredentials(String? username, String? password,
      {String? captcha}) {
    if (username.isNullOrWithoutChars && password.isNullOrWithoutChars) {
      throw ValidationError(
          Validations.codeSignInEmptyFields, Validations.msgSignInEmptyFields);
    }

    if (username.isNullOrWithoutChars) {
      throw ValidationError(Validations.codeSignInEmptyUsername,
          Validations.msgSignInEmptyUsername);
    }

    if (password.isNullOrWithoutChars) {
      throw ValidationError(Validations.codeSignInEmptyPassword,
          Validations.msgSignInEmptyPassword);
    }

    // if (captcha.isNullOrWithoutChars) {
    //   throw ValidationError(
    //       Validations.codeSignInEmptyCaptcha,
    //       Validations.msgSignInEmptyCaptcha
    //   );
    // }
  }
}
