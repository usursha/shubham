import 'package:equatable/equatable.dart';
import 'package:monitoring/features/login/data/model/sign_response_model.dart';

class BulkUploadEntity extends Equatable {
  final String accessToken;
  final String refreshToken;
  // final Representation representation;

  const BulkUploadEntity({
    required this.accessToken,
    required this.refreshToken,
  });

  @override
  List<Object?> get props => [accessToken, refreshToken];
}
