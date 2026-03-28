part of 'change_password_bloc.dart';

@freezed
sealed class ChangePasswordState with _$ChangePasswordState {
  const factory ChangePasswordState({
    @Default(BlocStatus.initial) BlocStatus verifyUser,
    @Default(BlocStatus.initial) BlocStatus updatePasswordUser,
  }) = _Initial;
}
