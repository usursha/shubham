import 'package:equatable/equatable.dart';

class LoginPageTranslation extends Equatable {
  final String password;
  final String userId;
  final String submit;
  final String forgetPassword;

  const LoginPageTranslation({
    required this.password,
    required this.userId,
    required this.submit,
    required this.forgetPassword,
  });

  @override
  List<Object?> get props => [
        password,
        userId,
        submit,
        forgetPassword,
      ];
}