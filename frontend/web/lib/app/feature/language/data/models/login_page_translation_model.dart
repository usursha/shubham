import '../../domain/entities/login_page_translation.dart';

class LoginPageTranslationModel extends LoginPageTranslation {
  const LoginPageTranslationModel({
    required super.password,
    required super.userId,
    required super.submit,
    required super.forgetPassword,
  });

  factory LoginPageTranslationModel.fromJson(Map<String, dynamic> json) {
    return LoginPageTranslationModel(
      password: json['Login-Page.Password'] ?? '',
      userId: json['Login-Page.User-id'] ?? '',
      submit: json['Login-Page.Submit'] ?? '',
      forgetPassword: json['Login-Page.Forget-Password'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Password': password,
      'User-id': userId,
      'Submit': submit,
      'Forget-Password': forgetPassword,
    };
  }
}