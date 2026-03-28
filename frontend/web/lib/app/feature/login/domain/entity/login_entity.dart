import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/login/data/model/sign_response_model.dart';

class BulkUploadEntity extends Equatable {
  final String accessToken;
  final String refreshToken;
  final Representation representation;

  const BulkUploadEntity(
      {required this.accessToken,
      required this.refreshToken,
      required this.representation});

  @override
  List<Object?> get props => [accessToken, refreshToken, representation];
}
