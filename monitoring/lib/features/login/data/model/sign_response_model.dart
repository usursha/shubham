import 'dart:convert';
import 'package:monitoring/features/login/domain/entity/login_entity.dart';

SignInResponseModel signInResponseModelFromJson(String str) =>
    SignInResponseModel.fromJson(json.decode(str));

String signInResponseModelToJson(SignInResponseModel data) =>
    json.encode(data.toJson());

class SignInResponseModel {
  String accessToken;
  String refreshToken;
  // Representation representation;

  SignInResponseModel({
    required this.accessToken,
    required this.refreshToken,
    // required this.representation,
  });

  factory SignInResponseModel.fromJson(Map<String, dynamic> json) =>
      SignInResponseModel(
        accessToken: json["accessToken"] ?? "",
        refreshToken: json["refreshToken"] ?? "",
        // representation: Representation.fromJson(json["representation"]),
      );

  Map<String, dynamic> toJson() => {
        "accessToken": accessToken,
        "refreshToken": refreshToken,
        // "representation": representation.toJson(),
      };

  toEntity() => BulkUploadEntity(
        accessToken: accessToken,
        refreshToken: refreshToken,
        // representation: representation,
      );
}

class Representation {
  UserDetails userDetails;
  List<dynamic> realmRoles;
  List<Group> groups;

  Representation({
    required this.userDetails,
    required this.realmRoles,
    required this.groups,
  });

  factory Representation.fromJson(Map<String, dynamic> json) => Representation(
        userDetails: UserDetails.fromJson(json["userDetails"]),
        realmRoles: List<dynamic>.from(json["realmRoles"].map((x) => x)),
        groups: List<Group>.from(json["groups"].map((x) => Group.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "userDetails": userDetails.toJson(),
        "realmRoles": List<dynamic>.from(realmRoles.map((x) => x)),
        "groups": List<dynamic>.from(groups.map((x) => x.toJson())),
      };
}

class Group {
  String id;
  String name;
  String path;
  dynamic parentId;
  dynamic subGroupCount;
  List<dynamic> subGroups;
  dynamic attributes;
  dynamic realmRoles;
  dynamic clientRoles;
  dynamic access;

  Group({
    required this.id,
    required this.name,
    required this.path,
    required this.parentId,
    required this.subGroupCount,
    required this.subGroups,
    required this.attributes,
    required this.realmRoles,
    required this.clientRoles,
    required this.access,
  });

  factory Group.fromJson(Map<String, dynamic> json) => Group(
        id: json["id"],
        name: json["name"],
        path: json["path"],
        parentId: json["parentId"],
        subGroupCount: json["subGroupCount"],
        subGroups: List<dynamic>.from(json["subGroups"].map((x) => x)),
        attributes: json["attributes"],
        realmRoles: json["realmRoles"],
        clientRoles: json["clientRoles"],
        access: json["access"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "path": path,
        "parentId": parentId,
        "subGroupCount": subGroupCount,
        "subGroups": List<dynamic>.from(subGroups.map((x) => x)),
        "attributes": attributes,
        "realmRoles": realmRoles,
        "clientRoles": clientRoles,
        "access": access,
      };
}

class UserDetails {
  String id;
  String username;
  String firstName;
  String lastName;
  String email;
  bool emailVerified;
  dynamic attributes;
  dynamic userProfileMetadata;
  dynamic self;
  dynamic origin;
  int createdTimestamp;
  bool enabled;
  bool totp;
  dynamic federationLink;
  dynamic serviceAccountClientId;
  dynamic credentials;
  List<dynamic> disableableCredentialTypes;
  List<dynamic> requiredActions;
  dynamic federatedIdentities;
  dynamic realmRoles;
  dynamic clientRoles;
  dynamic clientConsents;
  int notBefore;
  dynamic applicationRoles;
  dynamic socialLinks;
  dynamic groups;
  Access access;

  UserDetails({
    required this.id,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.emailVerified,
    required this.attributes,
    required this.userProfileMetadata,
    required this.self,
    required this.origin,
    required this.createdTimestamp,
    required this.enabled,
    required this.totp,
    required this.federationLink,
    required this.serviceAccountClientId,
    required this.credentials,
    required this.disableableCredentialTypes,
    required this.requiredActions,
    required this.federatedIdentities,
    required this.realmRoles,
    required this.clientRoles,
    required this.clientConsents,
    required this.notBefore,
    required this.applicationRoles,
    required this.socialLinks,
    required this.groups,
    required this.access,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) => UserDetails(
        id: json["id"],
        username: json["username"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        email: json["email"],
        emailVerified: json["emailVerified"],
        attributes: json["attributes"],
        userProfileMetadata: json["userProfileMetadata"],
        self: json["self"],
        origin: json["origin"],
        createdTimestamp: json["createdTimestamp"],
        enabled: json["enabled"],
        totp: json["totp"],
        federationLink: json["federationLink"],
        serviceAccountClientId: json["serviceAccountClientId"],
        credentials: json["credentials"],
        disableableCredentialTypes: List<dynamic>.from(
            json["disableableCredentialTypes"].map((x) => x)),
        requiredActions:
            List<dynamic>.from(json["requiredActions"].map((x) => x)),
        federatedIdentities: json["federatedIdentities"],
        realmRoles: json["realmRoles"],
        clientRoles: json["clientRoles"],
        clientConsents: json["clientConsents"],
        notBefore: json["notBefore"],
        applicationRoles: json["applicationRoles"],
        socialLinks: json["socialLinks"],
        groups: json["groups"],
        access: Access.fromJson(json["access"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "emailVerified": emailVerified,
        "attributes": attributes,
        "userProfileMetadata": userProfileMetadata,
        "self": self,
        "origin": origin,
        "createdTimestamp": createdTimestamp,
        "enabled": enabled,
        "totp": totp,
        "federationLink": federationLink,
        "serviceAccountClientId": serviceAccountClientId,
        "credentials": credentials,
        "disableableCredentialTypes":
            List<dynamic>.from(disableableCredentialTypes.map((x) => x)),
        "requiredActions": List<dynamic>.from(requiredActions.map((x) => x)),
        "federatedIdentities": federatedIdentities,
        "realmRoles": realmRoles,
        "clientRoles": clientRoles,
        "clientConsents": clientConsents,
        "notBefore": notBefore,
        "applicationRoles": applicationRoles,
        "socialLinks": socialLinks,
        "groups": groups,
        "access": access.toJson(),
      };
}

class Access {
  bool manageGroupMembership;
  bool view;
  bool mapRoles;
  bool impersonate;
  bool manage;

  Access({
    required this.manageGroupMembership,
    required this.view,
    required this.mapRoles,
    required this.impersonate,
    required this.manage,
  });

  factory Access.fromJson(Map<String, dynamic> json) => Access(
        manageGroupMembership: json["manageGroupMembership"],
        view: json["view"],
        mapRoles: json["mapRoles"],
        impersonate: json["impersonate"],
        manage: json["manage"],
      );

  Map<String, dynamic> toJson() => {
        "manageGroupMembership": manageGroupMembership,
        "view": view,
        "mapRoles": mapRoles,
        "impersonate": impersonate,
        "manage": manage,
      };
}
