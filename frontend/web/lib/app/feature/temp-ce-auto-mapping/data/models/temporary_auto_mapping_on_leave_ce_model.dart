import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/app/feature/temp-ce-auto-mapping/domain/entities/temporary_auto_mapping_on_leave_ce.dart';

import '../../../../../commons/json_converters/int_converter.dart';
import '../../../../../commons/json_converters/string_converter.dart';

part 'temporary_auto_mapping_on_leave_ce_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class TemporaryAutoMappingOnLeaveCEModel extends TemporaryAutoMappingOnLeaveCE {
  const TemporaryAutoMappingOnLeaveCEModel({
    required super.userId,
    required super.userName,
    required super.leaveId,
    required super.startRange,
    required super.endRange,
    required super.fullName,
    required super.emailId,
    required super.address,
    required super.mappedAtm,
    required super.totalAtms,
    required super.percentageMapped,
    super.profilePic,
  });

  factory TemporaryAutoMappingOnLeaveCEModel.fromJson(Map<String, dynamic> json) => 
      _$TemporaryAutoMappingOnLeaveCEModelFromJson(json);

  Map<String, dynamic> toJson() => _$TemporaryAutoMappingOnLeaveCEModelToJson(this);

  factory TemporaryAutoMappingOnLeaveCEModel.fromEntity(TemporaryAutoMappingOnLeaveCE entity) {
    return TemporaryAutoMappingOnLeaveCEModel(
      userId: entity.userId,
      userName: entity.userName,
      leaveId: entity.leaveId,
      startRange: entity.startRange,
      endRange: entity.endRange,
      fullName: entity.fullName,
      emailId: entity.emailId,
      address: entity.address,
      mappedAtm: entity.mappedAtm,
      totalAtms: entity.totalAtms,
      percentageMapped: entity.percentageMapped,
      profilePic: entity.profilePic,
    );
  }

  TemporaryAutoMappingOnLeaveCE toEntity() {
    return TemporaryAutoMappingOnLeaveCE(
      userId: userId,
      userName: userName,
      leaveId: leaveId,
      startRange: startRange,
      endRange: endRange,
      fullName: fullName,
      emailId: emailId,
      address: address,
      mappedAtm: mappedAtm,
      totalAtms: totalAtms,
      percentageMapped: percentageMapped,
      profilePic: profilePic,
    );
  }
}
