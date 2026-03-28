// To parse this JSON data, do
//
//     final usersReposneModel = usersReposneModelFromJson(jsonString);

import 'dart:convert';

import 'package:ops360/app/feature/user_bulk_upload/domain/entity/user_list_entity.dart';

UsersReposneModel usersReposneModelFromJson(String str) =>
    UsersReposneModel.fromJson(json.decode(str));

String usersReposneModelToJson(UsersReposneModel data) =>
    json.encode(data.toJson());

class UsersReposneModel {
  int responseCode;
  String message;
  Data data;

  UsersReposneModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory UsersReposneModel.fromJson(Map<String, dynamic> json) =>
      UsersReposneModel(
        responseCode: json["responseCode"],
        message: json["message"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "message": message,
        "data": data.toJson(),
      };
}

Data dataReposneModelFromJson(String str) => Data.fromJson(json.decode(str));

String dataReposneModelToJson(Data data) => json.encode(data.toJson());

class Data {
  List<ListElement> list;

  Data({
    required this.list,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        list: List<ListElement>.from(
            json["list"].map((x) => ListElement.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "list": List<dynamic>.from(list.map((x) => x.toJson())),
      };

  toEntity() => UsersListResponseEntity(listElement: list);
}

class ListElement {
  String? id;
  String? username;
  String? firstName;
  String? lastName;
  String? email;
  bool emailVerified;
  Attributes? attributes;
  dynamic userProfileMetadata;
  dynamic self;
  dynamic origin;
  int? createdTimestamp;
  bool? enabled;
  bool? totp;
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

  ListElement({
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

  factory ListElement.fromJson(Map<String, dynamic> json) => ListElement(
        id: json["id"] ?? "",
        username: json["username"] ?? "",
        firstName: json["firstName"] ?? "",
        lastName: json["lastName"] ?? "",
        email: json["email"] ?? "",
        emailVerified: json["emailVerified"] ?? "",
        attributes: json["attributes"] == null
            ? null
            : Attributes.fromJson(json["attributes"]),
        userProfileMetadata: json["userProfileMetadata"] ?? "",
        self: json["self"] ?? "",
        origin: json["origin"] ?? "",
        createdTimestamp: json["createdTimestamp"] ?? "",
        enabled: json["enabled"] ?? "",
        totp: json["totp"] ?? "",
        federationLink: json["federationLink"] ?? "",
        serviceAccountClientId: json["serviceAccountClientId"] ?? "",
        credentials: json["credentials"] ?? "",
        disableableCredentialTypes: List<dynamic>.from(
            json["disableableCredentialTypes"].map((x) => x)),
        requiredActions:
            List<dynamic>.from(json["requiredActions"].map((x) => x)),
        federatedIdentities: json["federatedIdentities"] ?? "",
        realmRoles: json["realmRoles"] ?? "",
        clientRoles: json["clientRoles"] ?? "",
        clientConsents: json["clientConsents"] ?? "",
        notBefore: json["notBefore"] ?? "",
        applicationRoles: json["applicationRoles"] ?? "",
        socialLinks: json["socialLinks"] ?? "",
        groups: json["groups"] ?? "",
        access: Access.fromJson(json["access"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "username": username,
        "firstName": firstName,
        "lastName": lastName,
        "email": email,
        "emailVerified": emailVerified,
        "attributes": attributes?.toJson(),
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

class Attributes {
  List<String>? mobile;
  List<String>? attributesPhoto;
  List<String>? photo;
  List<String>? additionalProp1;
  List<String>? additionalProp3;
  List<String>? additionalProp2;

  Attributes({
    this.mobile,
    this.attributesPhoto,
    this.photo,
    this.additionalProp1,
    this.additionalProp3,
    this.additionalProp2,
  });

  factory Attributes.fromJson(Map<String, dynamic> json) => Attributes(
        mobile: json["Mobile"] == null
            ? []
            : List<String>.from(json["Mobile"]!.map((x) => x)),
        attributesPhoto: json["photo"] == null
            ? []
            : List<String>.from(json["photo"]!.map((x) => x)),
        photo: json["Photo"] == null
            ? []
            : List<String>.from(json["Photo"]!.map((x) => x)),
        additionalProp1: json["additionalProp1"] == null
            ? []
            : List<String>.from(json["additionalProp1"]!.map((x) => x)),
        additionalProp3: json["additionalProp3"] == null
            ? []
            : List<String>.from(json["additionalProp3"]!.map((x) => x)),
        additionalProp2: json["additionalProp2"] == null
            ? []
            : List<String>.from(json["additionalProp2"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "Mobile":
            mobile == null ? [] : List<dynamic>.from(mobile!.map((x) => x)),
        "photo": attributesPhoto == null
            ? []
            : List<dynamic>.from(attributesPhoto!.map((x) => x)),
        "Photo": photo == null ? [] : List<dynamic>.from(photo!.map((x) => x)),
        "additionalProp1": additionalProp1 == null
            ? []
            : List<dynamic>.from(additionalProp1!.map((x) => x)),
        "additionalProp3": additionalProp3 == null
            ? []
            : List<dynamic>.from(additionalProp3!.map((x) => x)),
        "additionalProp2": additionalProp2 == null
            ? []
            : List<dynamic>.from(additionalProp2!.map((x) => x)),
      };
}
