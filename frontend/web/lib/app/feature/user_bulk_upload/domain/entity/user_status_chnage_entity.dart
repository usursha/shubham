import 'package:equatable/equatable.dart';

import '../../data/model/user_status_chnage_response_model.dart' as dtm;

class UserStatusChangeEntity extends Equatable {
  final String data;

  const UserStatusChangeEntity({required this.data});

  @override
  List<Object?> get props => [data];
}
