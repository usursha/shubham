import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ops360/View/Auth/password_update/update_password_page.dart';
import 'package:ops360/app/feature/profile/domain/usecases/login_update_password_uc.dart';
import 'package:ops360/app/feature/profile/domain/usecases/update_password_uc.dart';

part 'change_password_event.dart';
part 'change_password_state.dart';
part 'change_password_bloc.freezed.dart';

class ChangePasswordBloc
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordBloc(
    this._loginUpdatePasswordUc,
    this._updatePasswordUc,
  ) : super(const ChangePasswordState()) {
    on<_UpdatePassword>(_onUpdatePassword);
    on<_VerifyUser>(_onVerifyUser);
    on<_ResetState>(_onResetState);
  }

  final LoginUpdatePasswordUc _loginUpdatePasswordUc;
  final UpdatePasswordUc _updatePasswordUc;

  FutureOr _onVerifyUser(
      _VerifyUser event, Emitter<ChangePasswordState> emit) async {
    try {
      emit(state.copyWith(verifyUser: BlocStatus.loading));
      final result =
          await _loginUpdatePasswordUc(params: event.useCaseRequestModel);
      result.fold((l) {
        emit(state.copyWith(verifyUser: BlocStatus.error));
      }, (r) {
        emit(state.copyWith(verifyUser: BlocStatus.success));
      });
    } catch (e) {
      emit(state.copyWith(verifyUser: BlocStatus.error));
    }
  }

  FutureOr _onUpdatePassword(
      _UpdatePassword event, Emitter<ChangePasswordState> emit) async {
    try {
      emit(state.copyWith(updatePasswordUser: BlocStatus.loading));
      final result = await _updatePasswordUc(params: event.useCaseRequestModel);
      result.fold((l) {
        emit(state.copyWith(updatePasswordUser: BlocStatus.error));
      }, (r) {
        emit(state.copyWith(updatePasswordUser: BlocStatus.success));
      });
    } catch (e) {
      emit(state.copyWith(updatePasswordUser: BlocStatus.error));
    }
  }

  FutureOr _onResetState(
      _ResetState resetState, Emitter<ChangePasswordState> emit) {
    emit(const ChangePasswordState());
  }
}
