import 'package:ceworkflow/app/core/enums/security_status_enum.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/entities/app_config_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';

class AuthScreenState extends Equatable {
  final BlocStatus status;
  final BlocStatus securityStatus;
  final String errorMsg;
  final AppConfigEntity? appConfigEntity;
  final SecurityStatusEnum securityStatusEnum;
  final bool isSecured;
  final bool isDebugged;
  final bool isEmulator;
  final bool isManualProxy;
  final bool isCompromised;
  final bool isOldVersion;
  final String currentAppVersion;

  const AuthScreenState({
    this.status = BlocStatus.initial,
    this.securityStatus = BlocStatus.initial,
    this.errorMsg = '',
    this.appConfigEntity,
    this.securityStatusEnum = SecurityStatusEnum.unknown,
    this.isSecured = false,
    this.isCompromised = false,
    this.isDebugged = false,
    this.isEmulator = false,
    this.isManualProxy = false,
    this.isOldVersion = false,
    this.currentAppVersion = "",
  });

  @override
  List<Object?> get props => [
    status,
    securityStatus,
    appConfigEntity,
    errorMsg,
    securityStatusEnum,
    isManualProxy,
    isEmulator,
    isDebugged,
    isCompromised,
    isSecured,
    isOldVersion,
    currentAppVersion
  ];

  AuthScreenState copyWith({
    BlocStatus? status,
    BlocStatus? securityStatus,
    String? errorMsg,
    AppConfigEntity? appConfigEntity,
    SecurityStatusEnum? securityStatusEnum,
    bool? isSecured,
    bool? isDebugged,
    bool? isEmulator,
    bool? isManualProxy,
    bool? isCompromised,
    bool? isOldVersion,
    String? currentAppVersion
  }) {
    return AuthScreenState(
      status: status ?? this.status,
      securityStatus: securityStatus ?? this.securityStatus,
      appConfigEntity: appConfigEntity ?? this.appConfigEntity,
      errorMsg: errorMsg ?? this.errorMsg,
      securityStatusEnum: securityStatusEnum ?? this.securityStatusEnum,
      isSecured: isSecured ?? this.isSecured,
      isDebugged: isDebugged ?? this.isDebugged,
      isEmulator: isEmulator ?? this.isEmulator,
      isManualProxy: isManualProxy ?? this.isManualProxy,
      isCompromised: isCompromised ?? this.isCompromised,
      isOldVersion: isOldVersion ?? this.isOldVersion,
      currentAppVersion: currentAppVersion ?? this.currentAppVersion,
    );
  }
}

