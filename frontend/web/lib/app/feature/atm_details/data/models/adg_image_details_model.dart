import 'package:json_annotation/json_annotation.dart';

import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'adg_image_details_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class ADGImageDetailsModel {
  @JsonKey(name: "srNo")
  final int srNo;
  @JsonKey(name: "atmId")
  final String atmId;
  @JsonKey(name: "ticketNumber")
  final String ticketNumber;
  @JsonKey(name: "createdDate")
  final String createdDate;
  @JsonKey(name: "lastModifiedBy")
  final String lastModifiedBy;
  @JsonKey(name: "owner")
  final String owner;
  @JsonKey(name: "vendor")
  final String vendor;
  @JsonKey(name: "subcallType")
  final String subcallType;
  @JsonKey(name: "internalRemark")
  final String internalRemark;
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "ticketType")
  final String ticketType;
  @JsonKey(name: "isFlagged")
  final int isFlagged;
  @JsonKey(name: "hoursPassed")
  final String hoursPassed;
  @JsonKey(name: "document")
  final String document;
  @JsonKey(name: "document1")
  final String document1;
  @JsonKey(name: "document2")
  final String document2;
  @JsonKey(name: "document3")
  final String document3;
  @JsonKey(name: "document4")
  final String document4;

  ADGImageDetailsModel({
    required this.srNo,
    required this.atmId,
    required this.ticketNumber,
    required this.createdDate,
    required this.lastModifiedBy,
    required this.owner,
    required this.vendor,
    required this.subcallType,
    required this.internalRemark,
    required this.status,
    required this.ticketType,
    required this.isFlagged,
    required this.hoursPassed,
    required this.document,
    required this.document1,
    required this.document2,
    required this.document3,
    required this.document4,
  });

  List<String> get documentsList {
    List<String> list = [];
    if (document.isNotEmpty) list.add(document);
    if (document1.isNotEmpty) list.add(document1);
    if (document2.isNotEmpty) list.add(document2);
    if (document3.isNotEmpty) list.add(document3);
    if (document4.isNotEmpty) list.add(document4);

    return list;
  }

  factory ADGImageDetailsModel.fromJson(Map<String, dynamic> json) => _$ADGImageDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ADGImageDetailsModelToJson(this);
}
