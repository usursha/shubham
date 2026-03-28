import 'package:ops360/app/feature/language/domain/entities/reset_password_translation.dart';

class ResetPasswordTranslationModel extends ResetPasswordTranslation {
  const ResetPasswordTranslationModel({
    required super.forgotPassword,
    required super.newPassword,
  });

  factory ResetPasswordTranslationModel.fromJson(Map<String, dynamic> json) {
    return ResetPasswordTranslationModel(
      forgotPassword: json['Reset-Password.Forgot-Password'] ?? '',
      newPassword: json['Reset-Password.New-Password'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Reset-Password.Forgot-Password': forgotPassword,
      'Reset-Password.New-Password': newPassword,
    };
  }
}