class Validations {
  static const int codeSignInEmptyFields = 1;
  static const int codeSignInEmptyUsername = 2;
  static const int codeSignInEmptyPassword = 3;
  static const int codeSignInEmptyCaptcha = 4;

  static const int codeVerificationEmptyToken = 5;

  static const String msgSignInEmptyFields =
      'Please enter your username and password';
  static const String msgSignInEmptyUsername = 'Please enter your username';
  static const String msgSignInEmptyPassword = 'Please enter your password';
  static const String msgSignInEmptyCaptcha = 'Please enter captcha';

  static const String msgVerificationEmptyToken = 'Please enter the code';
}

class Comps {
  static const int signInUsernameField = 1;
  static const int signInPasswordField = 2;
  static const int signInCaptchaField = 3;
  static const int signInSignInButton = 4;

  static const int verificationTokenField = 5;
}

const errorCompMappings = <int, List<int>>{
  Validations.codeSignInEmptyFields: [
    Comps.signInUsernameField,
    Comps.signInPasswordField,
    Comps.signInCaptchaField
  ],
  Validations.codeSignInEmptyUsername: [Comps.signInUsernameField],
  Validations.codeSignInEmptyPassword: [Comps.signInPasswordField],
  Validations.codeSignInEmptyCaptcha: [Comps.signInCaptchaField],
  Validations.codeVerificationEmptyToken: [Comps.verificationTokenField]
};
