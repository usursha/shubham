import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/core/session_storage/session_storage.dart';
import 'package:ops360/app/feature/login/domain/entity/login_entity.dart';

class LoginState extends Equatable {
  final BlocStatus status;
  final BlocStatus logOutStatus;
  final String errorMsg;
  final bool isPasswordShow;
  final bool isLoggedOut;
  final BulkUploadEntity? loginEntity;

  const LoginState({
    this.status = BlocStatus.initial,
    this.logOutStatus = BlocStatus.initial,
    this.errorMsg = '',
    this.loginEntity,
    this.isPasswordShow = true,
    this.isLoggedOut = true,
  });

  @override
  List<Object?> get props =>
      [errorMsg, status, loginEntity, logOutStatus, isLoggedOut];

  bool get isLoggedIn => SessionStorageService.getAuthToken() != null;

  LoginState copyWith({
    BlocStatus? status,
    BlocStatus? logOutStatus,
    String? errorMsg,
    BulkUploadEntity? loginEntity,
    bool? isAuthenticated,
    bool? isLoggedOut,
  }) {
    return LoginState(
      status: status ?? this.status,
      logOutStatus: logOutStatus ?? this.logOutStatus,
      isLoggedOut: isLoggedOut ?? this.isLoggedOut,
      errorMsg: errorMsg ?? this.errorMsg,
      loginEntity: loginEntity ?? this.loginEntity,
    );
  }
}
