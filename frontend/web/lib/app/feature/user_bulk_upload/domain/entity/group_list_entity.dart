import 'package:equatable/equatable.dart';

import '../../data/model/group_list_response_model.dart' as gpm;

class GroupListEntity extends Equatable {
  List<gpm.ListElement> listElement;

  GroupListEntity({required this.listElement});

  @override
  List<Object?> get props => [listElement];
}
