import 'package:ops360/app/feature/profile/domain/entities/privacy_policy.dart';

class PrivacyPolicyModel extends PrivacyPolicy {
  const PrivacyPolicyModel({
    required super.srno,
    required super.content,
  });

  factory PrivacyPolicyModel.fromJson(Map<String, dynamic> json) {
    return PrivacyPolicyModel(
      srno: json['srno'],
      content: json['content'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'srno': srno,
      'content': content,
    };
  }
}
