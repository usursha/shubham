import 'package:ceworkflow/app/feature/login/data/models/login_response_model.dart';
import 'package:equatable/equatable.dart';

class LoginEntity extends Equatable {
  final LoginResponseModel loginResponseModel;

  const LoginEntity({required this.loginResponseModel});

  @override
  List<Object?> get props => [loginResponseModel];
}
