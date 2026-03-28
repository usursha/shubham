part of 'profile_bloc.dart';

class ProfileState extends StateWrapper {
  final ProfileEntity? profileEntity;
  final BlocStatus updateProfileStatus;

  const ProfileState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.profileEntity,
    this.updateProfileStatus = BlocStatus.initial,
  });

  @override
  List<Object?> get props => [
        status,
        errorMsg,
        profileEntity,
        updateProfileStatus,
      ];

  ProfileState copyWith({
    BlocStatus? status,
    String? errorMsg,
    int? selectedTab,
    ProfileEntity? profileEntity,
    BlocStatus? updateProfileStatus,
  }) {
    return ProfileState(
      status: status ?? super.status,
      profileEntity: profileEntity ?? this.profileEntity,
      errorMsg: errorMsg ?? '',
      updateProfileStatus: updateProfileStatus ?? this.updateProfileStatus,
    );
  }
}
