
import 'dart:async';

import 'package:ceworkflow/app/core/enums/security_status_enum.dart';
import 'package:ceworkflow/app/data/exception_handler.dart';
import 'package:ceworkflow/app/feature/auth_screen/domain/use_cases/app_config_load_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:root_jailbreak_sniffer/rjsniffer.dart';
import 'auth_screen_event.dart';
import 'auth_screen_state.dart';

class AuthScreenBloc extends Bloc<AuthScreenEvent, AuthScreenState> {
  AppConfigUseCase appConfigUseCase;

  AuthScreenBloc({required this.appConfigUseCase,}) :
  super(const AuthScreenState(),) {
    on<AppConfigLoadEvent>(appConfigLoadEvent);
    on<CheckDefaultSettingsEvent>(checkDefaultSettingsEvent);
  }

  void checkDefaultSettingsEvent(CheckDefaultSettingsEvent event, Emitter<AuthScreenState> emit,) async
  {
    emit(state.copyWith(securityStatus: BlocStatus.loading),);
    SecurityStatusEnum securityState = SecurityStatusEnum.unknown;

    String version = await getVersion();
    await Future.delayed(Duration(milliseconds: 500));
    // Stream<void>.periodic(Duration(seconds: 30)).listen((_) async {
          if(kDebugMode)
          {
            securityState = SecurityStatusEnum.secured;
            emit(state.copyWith(
                securityStatus: BlocStatus.success,
                isCompromised: false,
                isDebugged: false,
                isEmulator: false,
                isManualProxy: false,
                securityStatusEnum: securityState,
                isSecured: false,
              currentAppVersion: version
            ),);
          }else{
            bool isCompromised = await Rjsniffer.amICompromised() ?? false; //Detect JailBreak and Root
            bool isDebugged = await Rjsniffer.amIDebugged() ?? false; //Detect being Debugged
            bool isEmulator = await Rjsniffer.amIEmulator() ?? false; //Detect Emulator Environment
            bool isManualProxy = await checkManualProxy();
            bool isAppSecure = false;
            if (isCompromised || isDebugged || isEmulator || isManualProxy) {
              isAppSecure = false;
              securityState = SecurityStatusEnum.notSecured;
            } else {
              isAppSecure = true;
              securityState = SecurityStatusEnum.secured;
            }
            ExceptionHandler().exceptionLog(msg:"Check App Security:\nsecurityState: $securityState\nisAppSecure: $isAppSecure\nisDebugged: $isDebugged\nisManualProxy: $isManualProxy\nisEmulator: $isEmulator\nisCompromised: $isCompromised");
            emit(state.copyWith(
              securityStatus: BlocStatus.success,
              isCompromised: isCompromised,
              isDebugged: isDebugged,
              isEmulator: isEmulator,
              isManualProxy: isManualProxy,
              securityStatusEnum: securityState,
              isSecured: isAppSecure,
              currentAppVersion: version
            ),);
          }
        // });

    add(AppConfigLoadEvent());
  }

  Future<bool> checkManualProxy() async {
    bool isProxyEnabled = false;
    // Platform messages are asynchronous, so we initialize in an async method.
    const platform = MethodChannel('flutter.native/helper');
    try {
      final bool result = await platform.invokeMethod("ManualProxy", {
        "isProxyEnabled": "",
      });
      isProxyEnabled = result;
    } on PlatformException catch (e) {
      ExceptionHandler().exceptionLog(msg: "checkManualProxy PlatformException ${e.message}");
    }
    return Future.value(isProxyEnabled);
  }

  void appConfigLoadEvent(AppConfigLoadEvent event, Emitter<AuthScreenState> emit,) async
  {
    try {
        emit(state.copyWith(status: BlocStatus.loading),);
        var response = await appConfigUseCase.call(params: UseCaseRequestModel());
        response.fold(
          (fail) => emit(
            state.copyWith(
              status: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            emit(state.copyWith(
              status: BlocStatus.success,
              appConfigEntity: res,
              isOldVersion: res.appConfigScreenResponseModel.version != state.currentAppVersion)
            );
          }
        );

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  Future<String> getVersion() async {
    final finalPackageInfo = await PackageInfo.fromPlatform();
    return finalPackageInfo.version;
  }
}