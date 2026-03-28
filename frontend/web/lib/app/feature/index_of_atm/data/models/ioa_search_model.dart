import 'package:meta/meta.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'ioa_search_model.g.dart';

@JsonSerializable(converters: [StringConverter()])
class IoaSearchModel {
  @JsonKey(name: "atmid")
  final String atmid;
  @JsonKey(name: "bankname")
  final String bankname;
  @JsonKey(name: "address")
  final String address;

  IoaSearchModel({
    required this.atmid,
    required this.bankname,
    required this.address,
  });

  static List<IoaSearchModel> fromList(List<dynamic> jsonList) {
    final list = <IoaSearchModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = IoaSearchModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  factory IoaSearchModel.fromJson(Map<String, dynamic> json) => _$IoaSearchModelFromJson(json);

  Map<String, dynamic> toJson() => _$IoaSearchModelToJson(this);
}
