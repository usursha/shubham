import 'package:ops360/Data/Remote/app_exception.dart';
import 'package:ops360/View/Auth/onboarding/models/auth_response.dart';

class AuthBaseState {
  const AuthBaseState();
}

class AuthIdleState extends AuthBaseState {
  const AuthIdleState();
}

class AuthInProgressState extends AuthBaseState {
  final String username;
  final String password;

  const AuthInProgressState(this.username, this.password);
}

class AuthSuccessState extends AuthBaseState {
  final String username;
  final String password;
  final AuthResponse result;

  const AuthSuccessState(this.username, this.password, this.result);
}

class BaseAuthErrorState extends AuthBaseState {
  final ResultException error;

  const BaseAuthErrorState(this.error);
}

class AuthErrorState extends BaseAuthErrorState {
  final String username;
  final String password;

  const AuthErrorState(this.username, this.password, super.error);
}

class ValidationErrorState extends BaseAuthErrorState {
  final String username;
  final String password;
  final List<int> affectedFields;

  const ValidationErrorState(
      this.username, this.password, super.error, this.affectedFields);
}

class AuthProcessFinalizationSuccessState extends AuthBaseState {
  const AuthProcessFinalizationSuccessState();
}
