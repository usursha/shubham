import '../../domain/entities/forgot_password_translation.dart';

class ForgotPasswordTranslationModel extends ForgotPasswordTranslation {
  const ForgotPasswordTranslationModel({
    required super.requestPasswordReset,
    required super.userId,
  });

  factory ForgotPasswordTranslationModel.fromJson(Map<String, dynamic> json) {
    return ForgotPasswordTranslationModel(
      requestPasswordReset: json['Forgot-Password.Request-password-reset'] ?? '',
      userId: json['Forgot-Password.User-id'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Forgot-Password.Request-password-reset': requestPasswordReset,
      'Forgot-Password.User-id': userId,
    };
  }
}