import 'package:ops360/View/Auth/onboarding/models/user.dart';

class AuthResponse {
  String accessToken;
  User user;

  AuthResponse({required this.accessToken, required this.user});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
        accessToken: json['accessToken'], user: User.fromJson(json['user']));
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'accessToken': accessToken, 'user': user.toJson()};
  }
}
