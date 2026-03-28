import 'package:ops360/Data/Remote/app_exception.dart';

class VerificationBaseState {
  const VerificationBaseState();
}

class VerificationIdleState extends VerificationBaseState {
  const VerificationIdleState();
}

class VerificationInProgressState extends VerificationBaseState {
  final String username;
  final String userId;
  final String token;

  const VerificationInProgressState(this.username, this.userId, this.token);
}

class VerificationSuccessState extends VerificationBaseState {
  final String username;
  final String userId;
  final String token;

  const VerificationSuccessState(this.username, this.userId, this.token);
}

class BaseVerificationErrorState extends VerificationBaseState {
  final ResultException error;

  const BaseVerificationErrorState(this.error);
}

class VerificationErrorState extends BaseVerificationErrorState {
  final String username;
  final String userId;
  final String token;

  const VerificationErrorState(
      this.username, this.userId, this.token, super.error);
}

class ValidationErrorState extends BaseVerificationErrorState {
  final String username;
  final String userId;
  final String? token;

  final List<int> affectedFields;

  const ValidationErrorState(
      this.username, this.userId, this.token, super.error, this.affectedFields);
}
