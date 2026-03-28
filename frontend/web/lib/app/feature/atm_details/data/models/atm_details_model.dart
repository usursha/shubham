import 'package:json_annotation/json_annotation.dart';

import 'package:ops360/commons/json_converters/string_converter.dart';

part 'atm_details_model.g.dart';

@JsonSerializable(converters: [StringConverter()])
class AtmDetailsModel {
  @JsonKey(name: "atmId")
  final String atmId;
  @JsonKey(name: "psid")
  final String psid;
  @JsonKey(name: "serialNo")
  final String serialNo;
  @JsonKey(name: "bankAccount")
  final String bankAccount;
  @JsonKey(name: "siteCategory")
  final String siteCategory;
  @JsonKey(name: "techLiveDate")
  final String techLiveDate;
  @JsonKey(name: "closureDate")
  final String closureDate;
  @JsonKey(name: "address")
  final String address;
  @JsonKey(name: "city")
  final String city;
  @JsonKey(name: "pincode")
  final String pincode;
  @JsonKey(name: "district")
  final String district;
  @JsonKey(name: "state")
  final String state;
  @JsonKey(name: "siteLatitude")
  final String siteLatitude;
  @JsonKey(name: "siteLongitude")
  final String siteLongitude;
  @JsonKey(name: "circle")
  final String circle;
  @JsonKey(name: "atmVpiId")
  final String atmVpiId;
  @JsonKey(name: "paid")
  final String paid;
  @JsonKey(name: "sourcingStrategy")
  final String sourcingStrategy;
  @JsonKey(name: "siteType")
  final String siteType;
  @JsonKey(name: "siteClassification")
  final String siteClassification;
  @JsonKey(name: "projectType")
  final String projectType;
  @JsonKey(name: "atmCrmUpi")
  final String atmCrmUpi;
  @JsonKey(name: "atmOem")
  final String atmOem;
  @JsonKey(name: "cashLiveDate")
  final String cashLiveDate;
  @JsonKey(name: "atmHandoverDate")
  final String atmHandoverDate;
  @JsonKey(name: "siteName")
  final String siteName;
  @JsonKey(name: "atmStatus")
  final String atmStatus;
  @JsonKey(name: "parentBranch")
  final String parentBranch;
  @JsonKey(name: "siteAccessHours")
  final String siteAccessHours;
  @JsonKey(name: "landlordName")
  final String landlordName;
  @JsonKey(name: "contactNumber")
  final String contactNumber;
  @JsonKey(name: "landlordCity")
  final String landlordCity;
  @JsonKey(name: "landlordEmailId")
  final String landlordEmailId;
  @JsonKey(name: "parentCity")
  final String parentCity;
  @JsonKey(name: "parentPinCode")
  final String parentPinCode;
  @JsonKey(name: "parentDistrict")
  final String parentDistrict;
  @JsonKey(name: "parentAddress")
  final String parentAddress;
  @JsonKey(name: "parentState")
  final String parentState;
  @JsonKey(name: "parentCircle")
  final String parentCircle;

  AtmDetailsModel({
    required this.atmId,
    required this.psid,
    required this.serialNo,
    required this.bankAccount,
    required this.siteCategory,
    required this.techLiveDate,
    required this.closureDate,
    required this.address,
    required this.city,
    required this.pincode,
    required this.district,
    required this.state,
    required this.siteLatitude,
    required this.siteLongitude,
    required this.circle,
    required this.atmVpiId,
    required this.paid,
    required this.sourcingStrategy,
    required this.siteType,
    required this.siteClassification,
    required this.projectType,
    required this.atmCrmUpi,
    required this.atmOem,
    required this.cashLiveDate,
    required this.atmHandoverDate,
    required this.siteName,
    required this.atmStatus,
    required this.parentBranch,
    required this.siteAccessHours,
    required this.landlordName,
    required this.contactNumber,
    required this.landlordCity,
    required this.landlordEmailId,
    required this.parentCity,
    required this.parentPinCode,
    required this.parentDistrict,
    required this.parentAddress,
    required this.parentState,
    required this.parentCircle,
  });

  static List<AtmDetailsModel> fromList(List<dynamic> jsonList) {
    final list = <AtmDetailsModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = AtmDetailsModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  factory AtmDetailsModel.fromJson(Map<String, dynamic> json) => _$AtmDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$AtmDetailsModelToJson(this);
}
