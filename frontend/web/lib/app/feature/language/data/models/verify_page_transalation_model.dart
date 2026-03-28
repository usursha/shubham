import '../../domain/entities/verify_page_translation.dart';

class VerifyPageTranslationModel extends VerifyPageTranslation {
  const VerifyPageTranslationModel({
    required super.totp,
  });

  factory VerifyPageTranslationModel.fromJson(Map<String, dynamic> json) {
    return VerifyPageTranslationModel(
      totp: json['Verify-Page.TOTP'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Verify-Page.TOTP': totp,
    };
  }
}