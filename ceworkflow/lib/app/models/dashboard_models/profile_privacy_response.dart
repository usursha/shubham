// To parse this JSON data, do
//
//     final profilePrivacyPolicyResponse = profilePrivacyPolicyResponseFromJson(jsonString);

import 'dart:convert';

ProfilePrivacyPolicyResponse profilePrivacyPolicyResponseFromJson(dynamic str) =>
    ProfilePrivacyPolicyResponse.fromJson(str);

String profilePrivacyPolicyResponseToJson(ProfilePrivacyPolicyResponse data) =>
    json.encode(data.toJson());

class ProfilePrivacyPolicyResponse {
  String? privacyPolicy;
  String? infoCollectionAndUser;
  String? dataSecurity;
  String? sharingOfInformation;

  ProfilePrivacyPolicyResponse({
    this.privacyPolicy,
    this.infoCollectionAndUser,
    this.dataSecurity,
    this.sharingOfInformation,
  });

  factory ProfilePrivacyPolicyResponse.fromJson(Map<String, dynamic> json) =>
      ProfilePrivacyPolicyResponse(
        privacyPolicy: json["privacyPolicy"],
        infoCollectionAndUser: json["infoCollectionAndUser"],
        dataSecurity: json["dataSecurity"],
        sharingOfInformation: json["sharingOFInformation"],
      );

  Map<String, dynamic> toJson() => {
        "privacyPolicy": privacyPolicy,
        "infoCollectionAndUser": infoCollectionAndUser,
        "dataSecurity": dataSecurity,
        "sharingOFInformation": sharingOfInformation,
      };
}
