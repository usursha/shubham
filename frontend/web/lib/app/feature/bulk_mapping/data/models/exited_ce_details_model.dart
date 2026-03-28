import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/extensions/string_extensions.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'exited_ce_details_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class ExitedCeDetailsModel {
  @JsonKey(name: "userId")
  final int userId;
  @JsonKey(name: "userName")
  final String userName;
  @JsonKey(name: "leaveId")
  final int leaveId;
  @JsonKey(name: "startRange")
  final String startRange;
  @JsonKey(name: "endRange")
  final String endRange;
  @JsonKey(name: "fullName")
  final String fullName;
  @JsonKey(name: "emailId")
  final String emailId;
  @JsonKey(name: "address")
  final String address;
  @JsonKey(name: "mappedAtm")
  final int mappedAtm;
  @JsonKey(name: "totalAtms")
  final int totalAtms;
  @JsonKey(name: "percentageMapped")
  final String percentageMapped;

  double get percent => percentageMapped.replaceAll("%", "").toInt.toDouble();
  static List<ExitedCeDetailsModel> fromList(List<dynamic> jsonList) {
    final list = <ExitedCeDetailsModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = ExitedCeDetailsModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  ExitedCeDetailsModel({
    required this.userId,
    required this.userName,
    required this.leaveId,
    required this.startRange,
    required this.endRange,
    required this.fullName,
    required this.emailId,
    required this.address,
    required this.mappedAtm,
    required this.totalAtms,
    required this.percentageMapped,
  });

  factory ExitedCeDetailsModel.fromJson(Map<String, dynamic> json) => _$ExitedCeDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ExitedCeDetailsModelToJson(this);
}
