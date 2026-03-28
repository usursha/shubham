
import 'dart:convert';

DateRangeMappedAtmRequestModel dateRangeMappedAtmRequestModelFromJson(String str) => DateRangeMappedAtmRequestModel.fromJson(json.decode(str));

String dateRangeMappedAtmRequestModelToJson(DateRangeMappedAtmRequestModel data) => json.encode(data.toJson());

class DateRangeMappedAtmRequestModel {
  String ceUserId;

  DateRangeMappedAtmRequestModel({
    required this.ceUserId,
  });

  factory DateRangeMappedAtmRequestModel.fromJson(Map<String, dynamic> json) => DateRangeMappedAtmRequestModel(
    ceUserId: json["ce-userId"],
  );

  Map<String, dynamic> toJson() => {
    "ce-userId": ceUserId,
  };
}
