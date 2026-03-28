
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PasswordToggleEvent extends LoginEvent {
  PasswordToggleEvent();
}

class SignInEnableCheckEvent extends LoginEvent {
  final String userId;
  final String password;
  SignInEnableCheckEvent({required this.userId, required this.password});
}

class UserLoginEvent extends LoginEvent {
  final String userId;
  final String password;
  UserLoginEvent({required this.userId, required this.password});
}

class UserDetailsEvent extends LoginEvent {
  UserDetailsEvent();
}

class RememberMeCheckEvent extends LoginEvent {
  RememberMeCheckEvent();
}

class RememberMeClickEvent extends LoginEvent {
  final BuildContext context;
  final String userId;
  final String passWord;
  final bool isRememberMe;
  RememberMeClickEvent({required this.context, required this.userId, required this.passWord, required this.isRememberMe});
}

class RemovedBannerMessageEvent extends LoginEvent {
  RemovedBannerMessageEvent();
}

