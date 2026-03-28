import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:monitoring/features/login/domain/entity/login_entity.dart';

class LoginState extends Equatable {
  final BlocStatus status;
  final String message;
  final bool isPasswordShow;
  final BulkUploadEntity? loginEntity;

  const LoginState({
    this.status = BlocStatus.initial,
    this.message = '',
    this.loginEntity,
    this.isPasswordShow = true,
  });

  @override
  List<Object?> get props => [message, status, loginEntity];

  LoginState copyWith({
    BlocStatus? status,
    String? message,
    BulkUploadEntity? loginEntity,
  }) {
    return LoginState(
      status: status ?? this.status,
      message: message ?? this.message,
      loginEntity: loginEntity ?? this.loginEntity,
    );
  }
}
