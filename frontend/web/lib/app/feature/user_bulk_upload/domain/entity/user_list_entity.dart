import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_response_model.dart';

import '../../../login/data/model/sign_response_model.dart';

class UsersListResponseEntity extends Equatable {
  List<ListElement> listElement;

  UsersListResponseEntity({required this.listElement});

  @override
  List<Object?> get props => [listElement];
}
