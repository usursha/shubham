import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/atm_details/data/models/photo_video_response_model.dart';

class PhotoVideoEntity extends Equatable {
  final List<PhotoVideoResponseModel> photoVideoList;

  const PhotoVideoEntity({required this.photoVideoList});

  @override
  List<Object?> get props => [photoVideoList];
}
