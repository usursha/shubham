// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

import 'package:ops360/app/feature/expiring_temp_mapping_single/data/models/upcomming_leave_model.dart';

class UpcomingLeaveEntity extends Equatable {
  final List< UpcomingLeave> ucommingLeaveModel;

  const UpcomingLeaveEntity ({required this.ucommingLeaveModel});
  

  @override
  List<Object> get props => [ucommingLeaveModel];
}
