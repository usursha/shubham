import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/user_creation_response_model.dart'
    as dtm;

class UserCreationEntity extends Equatable {
  final String userCreationData;

  const UserCreationEntity({required this.userCreationData});

  @override
  List<Object?> get props => [userCreationData];
}
