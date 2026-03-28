import 'package:equatable/equatable.dart';

import '../../data/model/user_details_update_response_model.dart' as uData;

class UserDetailsUpdateEntity extends Equatable {
  final uData.Data userCreationData;

  const UserDetailsUpdateEntity({required this.userCreationData});

  @override
  List<Object?> get props => [userCreationData];
}
