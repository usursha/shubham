
import 'dart:convert';

List<SecondaryCeDetailsResponseModel> secondaryCeDetailsResponseModelFromJson(String str) => List<SecondaryCeDetailsResponseModel>.from(json.decode(str).map((x) => SecondaryCeDetailsResponseModel.fromJson(x)));

String secondaryCeDetailsResponseModelToJson(List<SecondaryCeDetailsResponseModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SecondaryCeDetailsResponseModel {
  String ceName;
  String ceProfile;
  String ceId;
  String area;
  String address;
  int assignedAtm;
  int mappedAtm;
  int remainingAtm;
  String atmDestance;

  SecondaryCeDetailsResponseModel({
    required this.ceName,
    required this.ceProfile,
    required this.ceId,
    required this.area,
    required this.address,
    required this.assignedAtm,
    required this.mappedAtm,
    required this.remainingAtm,
    required this.atmDestance,
  });

  factory SecondaryCeDetailsResponseModel.fromJson(Map<String, dynamic> json) => SecondaryCeDetailsResponseModel(
    ceName: json["ce_name"],
    ceProfile: json["ce_profile"],
    ceId: json["ce_id"],
    area: json["area"],
    address: json["address"],
    assignedAtm: json["assigned_atm"],
    mappedAtm: json["mapped_atm"],
    remainingAtm: json["remaining_atm"],
    atmDestance: json["atm_destance"],
  );

  Map<String, dynamic> toJson() => {
    "ce_name": ceName,
    "ce_profile": ceProfile,
    "ce_id": ceId,
    "area": area,
    "address": address,
    "assigned_atm": assignedAtm,
    "mapped_atm": mappedAtm,
    "remaining_atm": remainingAtm,
    "atm_destance": atmDestance,
  };
}
