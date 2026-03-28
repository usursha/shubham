import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'adg_image_remark_model.g.dart';

@JsonSerializable(converters: [IntConverter(), StringConverter()])
class ADGImageRemarkModel {
  @JsonKey(name: "id")
  final int id;
  @JsonKey(name: "srno")
  final int srno;
  @JsonKey(name: "formattedEtaDateTime")
  final String formattedEtaDateTime;

  ADGImageRemarkModel({
    required this.id,
    required this.srno,
    required this.formattedEtaDateTime,
  });

  static List<ADGImageRemarkModel> fromList(List<dynamic> jsonList) {
    final list = <ADGImageRemarkModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = ADGImageRemarkModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  factory ADGImageRemarkModel.fromJson(Map<String, dynamic> json) => _$ADGImageRemarkModelFromJson(json);

  Map<String, dynamic> toJson() => _$ADGImageRemarkModelToJson(this);
}
