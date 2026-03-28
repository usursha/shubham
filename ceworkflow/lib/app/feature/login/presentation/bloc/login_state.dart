import 'package:ceworkflow/app/feature/login/domain/entities/login_entity.dart';
import 'package:ceworkflow/app/feature/login/domain/entities/user_details_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class LoginState extends Equatable {
  final BlocStatus status;
  final String errorMsg;
  final bool isPasswordVisible;
  final bool isSignInEnable;
  final bool isRememberMeEnable;
  final bool navigateToLanguageScreen;
  final bool navigateToDashboardScreen;
  final LoginEntity? loginEntity;
  final UserDetailsEntity? userDetailsEntity;
  final String isRememberMeUserId;
  final String isRememberMePassword;

  const LoginState({
    this.status = BlocStatus.initial,
    this.errorMsg = '',
    this.loginEntity,
    this.userDetailsEntity,
    this.isPasswordVisible = false,
    this.isSignInEnable = false,
    this.isRememberMeEnable = false,
    this.navigateToLanguageScreen = false,
    this.navigateToDashboardScreen = false,
    this.isRememberMeUserId = "",
    this.isRememberMePassword = "",
  });

  @override
  List<Object?> get props => [
    status,
    loginEntity,
    errorMsg,
    isPasswordVisible,
    isSignInEnable,
    isRememberMeEnable,
    userDetailsEntity,
    isRememberMePassword,
    isRememberMeUserId,
    navigateToLanguageScreen,
    navigateToDashboardScreen
  ];

  LoginState copyWith({
    BlocStatus? status,
    String? errorMsg,
    LoginEntity? loginEntity,
    UserDetailsEntity? userDetailsEntity,
    bool? isPasswordVisible,
    bool? isSignInEnable,
    bool? isRememberMeEnable,
    bool? navigateToLanguage,
    bool? navigateToDashboardScreen,
    String? isRememberMeUserId,
    String? isRememberMePassword,
  }) {
    return LoginState(
      status: status ?? this.status,
      loginEntity: loginEntity ?? this.loginEntity,
      userDetailsEntity: userDetailsEntity ?? this.userDetailsEntity,
      errorMsg: errorMsg ?? this.errorMsg,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isSignInEnable: isSignInEnable ?? this.isSignInEnable,
      isRememberMeEnable: isRememberMeEnable ?? this.isRememberMeEnable,
      isRememberMeUserId: isRememberMeUserId ?? this.isRememberMeUserId,
      isRememberMePassword: isRememberMePassword ?? this.isRememberMePassword,
      navigateToLanguageScreen: navigateToLanguage ?? this.navigateToLanguageScreen,
      navigateToDashboardScreen: navigateToDashboardScreen ?? this.navigateToDashboardScreen,
    );
  }
}

