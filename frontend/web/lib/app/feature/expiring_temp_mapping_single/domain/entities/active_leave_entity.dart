// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/active_leaves_model.dart';


class ActiveLeaveEntity extends Equatable {
  final List<ActiveLeave> activeLeaves;

  const ActiveLeaveEntity ({required this.activeLeaves});
  

  @override
  List<Object> get props => [activeLeaves];
}
