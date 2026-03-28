import 'package:json_annotation/json_annotation.dart';
import 'package:ops360/commons/json_converters/int_converter.dart';
import 'package:ops360/commons/json_converters/string_converter.dart';

part 'adg_image_list_model.g.dart';

/// note: ADG = ATM Details Gallery
@JsonSerializable(converters: [IntConverter(), StringConverter()])
class ADGImageListModel {
  @JsonKey(name: "srno")
  final int srno;
  @JsonKey(name: "ticketNumber")
  final String ticketNumber;
  @JsonKey(name: "status")
  final String status;
  @JsonKey(name: "ticketType")
  final String ticketType;
  @JsonKey(name: "isFlagged")
  final int isFlagged;
  @JsonKey(name: "hoursPassed")
  final String hoursPassed;
  @JsonKey(name: "noOfAttachments")
  final int noOfAttachments;
  @JsonKey(name: "thumbnailImage")
  final String thumbnailImage;

  ADGImageListModel({
    required this.srno,
    required this.ticketNumber,
    required this.status,
    required this.ticketType,
    required this.isFlagged,
    required this.hoursPassed,
    required this.noOfAttachments,
    required this.thumbnailImage,
  });
  static List<ADGImageListModel> fromList(List<dynamic> jsonList) {
    final list = <ADGImageListModel>[];
    for (final elementJson in jsonList) {
      try {
        final obj = ADGImageListModel.fromJson(elementJson as Map<String, dynamic>);
        list.add(obj);
      } catch (e) {
        print('error $e parsing $elementJson');
      }
    }
    return list;
  }

  bool get isTicketStatusClosed {
    return status.toLowerCase() == "close";
  }

  bool get isFlaggedBool => isFlagged == 1;

  factory ADGImageListModel.fromJson(Map<String, dynamic> json) => _$ADGImageListModelFromJson(json);

  Map<String, dynamic> toJson() => _$ADGImageListModelToJson(this);
}
