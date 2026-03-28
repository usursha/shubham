part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class LoadProfileData extends ProfileEvent {
  const LoadProfileData();
}

class UploadProfilePic extends ProfileEvent {
  const UploadProfilePic({
    required this.image,
    required this.imageName,
  });
  final Uint8List image;
  final String imageName;
}

class DeleteProfilePicture extends ProfileEvent {
  const DeleteProfilePicture({
    required this.imageId,
  });
  final String imageId;
}
