// To parse this JSON data, do
//
//     final groupListResponseModel = groupListResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:ops360/app/feature/user_bulk_upload/domain/entity/group_list_entity.dart';

GroupListResponseModel groupListResponseModelFromJson(String str) =>
    GroupListResponseModel.fromJson(json.decode(str));

String groupListResponseModelToJson(GroupListResponseModel data) =>
    json.encode(data.toJson());

class GroupListResponseModel {
  int responseCode;
  String message;
  Data data;

  GroupListResponseModel({
    required this.responseCode,
    required this.message,
    required this.data,
  });

  factory GroupListResponseModel.fromJson(Map<String, dynamic> json) =>
      GroupListResponseModel(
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

Data dataGroupListResponseModelFromJson(String str) =>
    Data.fromJson(json.decode(str));

String dataGroupListResponseModelToJson(Data data) =>
    json.encode(data.toJson());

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

  toEntity() => GroupListEntity(listElement: list);
}

class ListElement {
  String? id;
  String? name;
  String? path;
  dynamic parentId;
  int? subGroupCount;
  List<dynamic> subGroups;
  dynamic attributes;
  dynamic realmRoles;
  dynamic clientRoles;
  Access access;

  ListElement({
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

  factory ListElement.fromJson(Map<String, dynamic> json) => ListElement(
        id: json["id"] ?? "",
        name: json["name"] ?? "",
        path: json["path"] ?? "",
        parentId: json["parentId"],
        subGroupCount: json["subGroupCount"],
        subGroups: List<dynamic>.from(json["subGroups"].map((x) => x)),
        attributes: json["attributes"],
        realmRoles: json["realmRoles"],
        clientRoles: json["clientRoles"],
        access: Access.fromJson(json["access"]),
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
        "access": access.toJson(),
      };
}

class Access {
  bool view;
  bool viewMembers;
  bool manageMembers;
  bool manage;
  bool manageMembership;

  Access({
    required this.view,
    required this.viewMembers,
    required this.manageMembers,
    required this.manage,
    required this.manageMembership,
  });

  factory Access.fromJson(Map<String, dynamic> json) => Access(
        view: json["view"],
        viewMembers: json["viewMembers"],
        manageMembers: json["manageMembers"],
        manage: json["manage"],
        manageMembership: json["manageMembership"],
      );

  Map<String, dynamic> toJson() => {
        "view": view,
        "viewMembers": viewMembers,
        "manageMembers": manageMembers,
        "manage": manage,
        "manageMembership": manageMembership,
      };
}
