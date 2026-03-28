import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_atm.dart';

import '../../../../../commons/json_converters/string_converter.dart';

part 'temporary_auto_mapping_atm_model.g.dart';

@JsonSerializable(converters: [
  StringConverter(),
])
class TemporaryAutoMappingATMModel extends TemporaryAutoMappingATM {
  @override
  @JsonKey(fromJson: _statusFromJson, toJson: _statusToJson)
  final bool status;

  @JsonKey(name: 'newCeUserId')
  final String newCeUserName;

  const TemporaryAutoMappingATMModel({
    required super.atmCode,
    required super.address,
    required this.newCeUserName,
    required super.fullName,
    required super.distance,
    required super.bankName,
    required this.status,
    required super.city,
    required super.newCeId,
  }) : super(status: status, newCeUserName: newCeUserName);

  factory TemporaryAutoMappingATMModel.fromJson(Map<String, dynamic> json) => _$TemporaryAutoMappingATMModelFromJson(json);

  Map<String, dynamic> toJson() => _$TemporaryAutoMappingATMModelToJson(this);

  factory TemporaryAutoMappingATMModel.fromEntity(TemporaryAutoMappingATM entity) {
    return TemporaryAutoMappingATMModel(
      atmCode: entity.atmCode,
      address: entity.address,
      newCeUserName: entity.newCeUserName,
      newCeId: entity.newCeId,
      fullName: entity.fullName,
      distance: entity.distance,
      bankName: entity.bankName,
      status: entity.status,
      city: entity.city,
    );
  }

  TemporaryAutoMappingATM toEntity() {
    return TemporaryAutoMappingATM(
      atmCode: atmCode,
      address: address,
      newCeId: newCeId,
      newCeUserName: newCeUserName,
      fullName: fullName,
      distance: distance,
      bankName: bankName,
      status: status,
      city: city,
    );
  }

  // Custom converter methods
  static bool _statusFromJson(String status) {
    return status.toUpperCase() == 'COMPLETED';
  }

  static String _statusToJson(bool status) {
    return status ? 'COMPLETED' : 'PENDING';
  }
}
