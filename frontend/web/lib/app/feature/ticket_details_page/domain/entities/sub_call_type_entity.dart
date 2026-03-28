import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/sub_call_type_response_model.dart';

class SubCallTypeEntity extends Equatable {
  final List<SubCallTypeResponseModel> subCallTypeList;

  const SubCallTypeEntity({required this.subCallTypeList});

  @override
  List<Object?> get props => [subCallTypeList];
}
