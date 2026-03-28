import 'package:json_annotation/json_annotation.dart';

import '../../../../../commons/json_converters/int_converter.dart';
import '../../../../../commons/json_converters/string_converter.dart';
import '../../domain/entities/temporary_auto_mapping_ce.dart';

part 'temporary_auto_mapping_ce_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class TemporaryAutoMappingCEModel extends TemporaryAutoMappingCE {
    @override
    @JsonKey(name: 'ce_user_id')
    final String ceUserId;

  @override
  @JsonKey(name: 'ce_user_name')
  final String? ceUserName;

  @override
  @JsonKey(name: 'city')
  final String city;
  
  @override
  @JsonKey(name: 'employee_code')
  final String employeeCode;
  
  @override
  @JsonKey(name: 'home_address')
  final String homeAddress;
  
  @override
  @JsonKey(name: 'atm_count')
  final int atmCount;
  
  @override
  @JsonKey(name: 'mapped_atm')
  final int mappedAtm;
  
  @override
  @JsonKey(name: 'remaining')
  final int remaining;

  const TemporaryAutoMappingCEModel({
    required this.ceUserId,
     this.ceUserName,
    required this.city,
    required this.employeeCode,
    required this.homeAddress,
    required this.atmCount,
    required this.mappedAtm,
    required this.remaining,
  }) : super(
          ceUserId: ceUserId,
          ceUserName: ceUserName,
          city: city,
          employeeCode: employeeCode,
          homeAddress: homeAddress,
          atmCount: atmCount,
          mappedAtm: mappedAtm,
          remaining: remaining,
        );

  factory TemporaryAutoMappingCEModel.fromJson(Map<String, dynamic> json) => 
      _$TemporaryAutoMappingCEModelFromJson(json);

  Map<String, dynamic> toJson() => _$TemporaryAutoMappingCEModelToJson(this);

  factory TemporaryAutoMappingCEModel.fromEntity(TemporaryAutoMappingCE entity) {
    return TemporaryAutoMappingCEModel(
      ceUserId: entity.ceUserId,
      ceUserName: entity.ceUserName,
      city: entity.city,
      employeeCode: entity.employeeCode,
      homeAddress: entity.homeAddress,
      atmCount: entity.atmCount,
      mappedAtm: entity.mappedAtm,
      remaining: entity.remaining,
    );
  }

  TemporaryAutoMappingCE toEntity() {
    return TemporaryAutoMappingCE(
      ceUserId: ceUserId,
      ceUserName: ceUserName,
      city: city,
      employeeCode: employeeCode,
      homeAddress: homeAddress,
      atmCount: atmCount,
      mappedAtm: mappedAtm,
      remaining: remaining,
    );
  }
}
