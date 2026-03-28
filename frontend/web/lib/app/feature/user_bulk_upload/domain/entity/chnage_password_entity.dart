import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/user_bulk_upload/data/model/chnage_password_response_model.dart';

class ChangePasswordEntity extends Equatable {
  final Data data;

  const ChangePasswordEntity({required this.data});

  @override
  List<Object?> get props => [data];
}
