// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ticket_raised_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TicketRaisedModel _$TicketRaisedModelFromJson(Map<String, dynamic> json) =>
    TicketRaisedModel(
      title: const StringConverter().fromJson(json['title']),
      value: const StringConverter().fromJson(json['value']),
      color: const StringConverter().fromJson(json['color']),
    );

Map<String, dynamic> _$TicketRaisedModelToJson(TicketRaisedModel instance) =>
    <String, dynamic>{
      'title': const StringConverter().toJson(instance.title),
      'value': const StringConverter().toJson(instance.value),
      'color': const StringConverter().toJson(instance.color),
    };
