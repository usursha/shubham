// To parse this JSON data, do
//
//     final profileResponseModel = profileResponseModelFromJson(jsonString);

import 'dart:convert';

ProfileResponseModel profileResponseModelFromJson(String str) => ProfileResponseModel.fromJson(json.decode(str));

String profileResponseModelToJson(ProfileResponseModel data) => json.encode(data.toJson());

class ProfileResponseModel {
  PersonalDetails personalDetails;
  WorkDetails workDetails;
  List<OrganizationHierarchy> organizationHierarchy;

  ProfileResponseModel({
    required this.personalDetails,
    required this.workDetails,
    required this.organizationHierarchy,
  });

  factory ProfileResponseModel.fromJson(Map<String, dynamic> json) => ProfileResponseModel(
        personalDetails: PersonalDetails.fromJson(json["personalDetails"]),
        workDetails: WorkDetails.fromJson(json["workDetails"]),
        organizationHierarchy: List<OrganizationHierarchy>.from(json["organizationHierarchy"].map((x) => OrganizationHierarchy.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "personalDetails": personalDetails.toJson(),
        "workDetails": workDetails.toJson(),
        "organizationHierarchy": List<dynamic>.from(organizationHierarchy.map((x) => x.toJson())),
      };
}

class OrganizationHierarchy {
  String username;
  String designation;

  OrganizationHierarchy({
    required this.username,
    required this.designation,
  });

  factory OrganizationHierarchy.fromJson(Map<String, dynamic> json) => OrganizationHierarchy(
        username: json["username"] ?? "",
        designation: json["designation"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "designation": designation,
      };
}

class PersonalDetails {
  String fullName;
  dynamic dateOfBirth;
  int phoneNumber;
  dynamic personalEmailAddress;
  dynamic permanentAddress;
  String currentAddress;
  String profileImageId;

  PersonalDetails({
    required this.fullName,
    required this.dateOfBirth,
    required this.phoneNumber,
    required this.personalEmailAddress,
    required this.permanentAddress,
    required this.currentAddress,
    required this.profileImageId,
  });

  factory PersonalDetails.fromJson(Map<String, dynamic> json) => PersonalDetails(
        fullName: json["fullName"] ?? "",
        dateOfBirth: json["dateOfBirth"] ?? "",
        phoneNumber: json["phoneNumber"] ?? 0,
        personalEmailAddress: json["personalEmailAddress"] ?? "",
        permanentAddress: json["permanentAddress"] ?? "",
        currentAddress: json["currentAddress"] ?? "",
        profileImageId: json["profileImageId"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "dateOfBirth": dateOfBirth,
        "phoneNumber": phoneNumber,
        "personalEmailAddress": personalEmailAddress,
        "permanentAddress": permanentAddress,
        "currentAddress": currentAddress,
        "profileImageId": profileImageId,
      };
}

class WorkDetails {
  String employeeId;
  dynamic dateOfJoining;
  dynamic area;
  String workEmailAddress;
  int atmAssigned;
  int channelExecutivesAssigned;

  WorkDetails({
    required this.employeeId,
    required this.dateOfJoining,
    required this.area,
    required this.workEmailAddress,
    required this.atmAssigned,
    required this.channelExecutivesAssigned,
  });

  factory WorkDetails.fromJson(Map<String, dynamic> json) => WorkDetails(
        employeeId: json["employeeId"] ?? "",
        dateOfJoining: json["dateOfJoining"] ?? "",
        area: json["area"] ?? "",
        workEmailAddress: json["workEmailAddress"] ?? "",
        atmAssigned: json["atmAssigned"] ?? 0,
        channelExecutivesAssigned: json["channelExecutivesAssigned"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "employeeId": employeeId,
        "dateOfJoining": dateOfJoining,
        "area": area,
        "workEmailAddress": workEmailAddress,
        "atmAssigned": atmAssigned,
        "channelExecutivesAssigned": channelExecutivesAssigned,
      };
}
