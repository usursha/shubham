// To parse this JSON data, do
//
//     final ticketRaisedModel = ticketRaisedModelFromJson(jsonString);

import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'ticket_raised_model.g.dart';

List<TicketRaisedModel> ticketRaisedModelFromJson(String str) =>
    List<TicketRaisedModel>.from(json.decode(str).map((x) => TicketRaisedModel.fromJson(x)));

String ticketRaisedModelToJson(List<TicketRaisedModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

@JsonSerializable(converters: [StringConverter()])
class TicketRaisedModel {
  @JsonKey(name: "title")
  String title;
  @JsonKey(name: "value")
  String value;
  @JsonKey(name: "color")
  String color;

  TicketRaisedModel({
    required this.title,
    required this.value,
    required this.color,
  });

  static List<TicketRaisedModel> fromList(List<dynamic> jsonList) {
    final list = <TicketRaisedModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = TicketRaisedModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  factory TicketRaisedModel.fromJson(Map<String, dynamic> json) => _$TicketRaisedModelFromJson(json);

  Map<String, dynamic> toJson() => _$TicketRaisedModelToJson(this);
}
