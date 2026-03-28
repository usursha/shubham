import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'atm_details_filter_model.g.dart';

@JsonSerializable()
class AtmDetailsFilterModel {
  @JsonKey(name: "ticketType")
  final List<TicketType> ticketType;
  @JsonKey(name: "status")
  final List<Status> status;
  @JsonKey(name: "createdDate")
  final List<CreatedDate> createdDate;

  AtmDetailsFilterModel({
    required this.ticketType,
    required this.status,
    required this.createdDate,
  });

  factory AtmDetailsFilterModel.fromJson(Map<String, dynamic> json) => _$AtmDetailsFilterModelFromJson(json);

  Map<String, dynamic> toJson() => _$AtmDetailsFilterModelToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class CreatedDate {
  @JsonKey(name: "dateString")
  final String dateString;
  @JsonKey(name: "count")
  final int count;

  CreatedDate({
    required this.dateString,
    required this.count,
  });

  factory CreatedDate.fromJson(Map<String, dynamic> json) => _$CreatedDateFromJson(json);

  Map<String, dynamic> toJson() => _$CreatedDateToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class Status {
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "count")
  final int count;

  Status({
    required this.status,
    required this.count,
  });

  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);

  Map<String, dynamic> toJson() => _$StatusToJson(this);
}

@JsonSerializable(converters: [StringConverter(), IntConverter()])
class TicketType {
  @JsonKey(name: "id")
  final int id;
  @JsonKey(name: "ticketType")
  final String ticketType;
  @JsonKey(name: "count")
  final int count;

  TicketType({
    required this.id,
    required this.ticketType,
    required this.count,
  });

  factory TicketType.fromJson(Map<String, dynamic> json) => _$TicketTypeFromJson(json);

  Map<String, dynamic> toJson() => _$TicketTypeToJson(this);
}
