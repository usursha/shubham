import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/login/data/model/sign_in_request_model.dart';

class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginClickEvent extends LoginEvent {
  SignInRequestModel signInRequestModel;
  LoginClickEvent({required this.signInRequestModel});
}

class LogoutClickEvent extends LoginEvent {
  LogoutClickEvent();
}

class ResetLoginState extends LoginEvent {
  ResetLoginState();
}
