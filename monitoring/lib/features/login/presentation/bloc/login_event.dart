import 'package:equatable/equatable.dart';
import 'package:monitoring/features/login/data/model/sign_in_request_model.dart';

class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginClickEvent extends LoginEvent {
  final SignInRequestModel signInRequestModel;
  LoginClickEvent({required this.signInRequestModel});
}

class LogoutClickEvent extends LoginEvent {
  LogoutClickEvent();
}
