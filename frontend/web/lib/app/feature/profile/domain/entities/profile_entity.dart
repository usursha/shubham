import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/profile/data/models/profile_response_model.dart';

class ProfileEntity extends Equatable {
  final ProfileResponseModel profileResponseModel;

  const ProfileEntity({required this.profileResponseModel});

  @override
  List<Object?> get props => [profileResponseModel];
}
