import 'package:ceworkflow/app/feature/login/data/models/user_details_response_model.dart';
import 'package:equatable/equatable.dart';

class UserDetailsEntity extends Equatable {
  final UserDetailsResponseModel userDetailsResponseModel;

  const UserDetailsEntity({required this.userDetailsResponseModel});

  @override
  List<Object?> get props => [userDetailsResponseModel];
}