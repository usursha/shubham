part of 'change_password_bloc.dart';

@freezed
sealed class ChangePasswordEvent with _$ChangePasswordEvent {
  const factory ChangePasswordEvent.verifyPassword(
      {required UseCaseRequestModel useCaseRequestModel}) = _VerifyUser;
  const factory ChangePasswordEvent.updatePassword(
      {required UseCaseRequestModel useCaseRequestModel}) = _UpdatePassword;
  const factory ChangePasswordEvent.resetState() = _ResetState;
}
