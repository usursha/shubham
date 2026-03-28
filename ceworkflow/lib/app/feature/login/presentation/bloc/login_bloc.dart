import 'package:ceworkflow/app/config/consts_strings.dart';
import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/feature/login/data/models/login_request_model.dart';
import 'package:ceworkflow/app/feature/login/data/models/user_details_response_model.dart';
import 'package:ceworkflow/app/feature/login/domain/use_cases/user_details_usercase.dart';
import 'package:ceworkflow/app/feature/login/domain/use_cases/user_login_usecase.dart';
import 'package:ceworkflow/app/security/Screenshots.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/enums/toast_type_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:flutter_framework/app/feature/toast_message_wrapper/toast_message_wrapper.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginUseCase loginUseCase;
  UserDetailsUseCase userDetailsUseCase;

  LoginBloc({required this.loginUseCase,required this.userDetailsUseCase}) :
  super(const LoginState(),) {
    on<PasswordToggleEvent>(passwordToggleEvent);
    on<UserLoginEvent>(userLoginEvent);
    on<SignInEnableCheckEvent>(signInEnableCheckEvent);
    on<RememberMeClickEvent>(rememberMeClickEvent);
    on<RemovedBannerMessageEvent>(removedBannerMessageEvent);
    on<UserDetailsEvent>(userDetailsEvent);
    on<RememberMeCheckEvent>(rememberMeCheckEvent);
  }

  void rememberMeCheckEvent(RememberMeCheckEvent event, Emitter<LoginState> emit,) async
  {
    String user = await SharedPrefUtils.getString(CommonStrings.rememberUser) ?? "";
    String pass = await SharedPrefUtils.getString(CommonStrings.rememberPass) ?? "";
    bool rememberMe = await SharedPrefUtils.getBool(CommonStrings.rememberMe) ?? false;
    if(rememberMe){
      emit(state.copyWith(isRememberMeEnable: true,isRememberMeUserId: user,isRememberMePassword: pass,isSignInEnable: true),);
    }else{
      emit(state.copyWith(isRememberMeEnable: false),);
    }
  }
  void removedBannerMessageEvent(RemovedBannerMessageEvent event, Emitter<LoginState> emit,) async
  {
    emit(state.copyWith(errorMsg: ""),);
  }
  void passwordToggleEvent(PasswordToggleEvent event, Emitter<LoginState> emit,) async
  {
    emit(state.copyWith(isPasswordVisible: !state.isPasswordVisible),);
  }
  void rememberMeClickEvent(RememberMeClickEvent event, Emitter<LoginState> emit,) async
  {
    if(event.userId.isEmpty || event.passWord.isEmpty)
    {
      ToastMessage.toastMessage(
          context: event.context,
          toastWrapperType: ToastWrapperType.warning,
          prefixIcon: "assets/figma_2/icons/info_icon.svg",
          title: "Alert",
          subTitle: "Kindly enter User Id and password first",
          action: (){});
    }else{
      if(event.isRememberMe)
      {
        emit(state.copyWith(isRememberMeEnable: event.isRememberMe,isRememberMeUserId: event.userId,isRememberMePassword: event.passWord),);
        SharedPrefUtils.saveString(CommonStrings.rememberUser, event.userId);
        SharedPrefUtils.saveString(CommonStrings.rememberPass, event.passWord);
        SharedPrefUtils.saveBool(CommonStrings.rememberMe, event.isRememberMe);
      }else{
        emit(state.copyWith(isRememberMeEnable: event.isRememberMe,isRememberMePassword: "",isRememberMeUserId: ""),);
        SharedPrefUtils.saveString(CommonStrings.rememberUser, "");
        SharedPrefUtils.saveString(CommonStrings.rememberPass, "");
        SharedPrefUtils.saveBool(CommonStrings.rememberMe, event.isRememberMe);
      }

    }
  }
  void signInEnableCheckEvent(SignInEnableCheckEvent event, Emitter<LoginState> emit,) async
  {
    emit(state.copyWith(isSignInEnable: (event.userId.isEmpty || event.password.isEmpty) ? false : true),);
  }
  void userLoginEvent(UserLoginEvent event, Emitter<LoginState> emit,) async
  {
    try {
        emit(
          state.copyWith(status: BlocStatus.loading),
        );
        var response = await loginUseCase.call(params: UseCaseRequestModel(body: loginRequestModelToJson(LoginRequestModel(username: event.userId, password: event.password))));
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
              loginEntity: res,
              errorMsg: ""
            ),);

            SharedPrefUtils.saveString(CommonStrings.userToken, res.loginResponseModel.accessToken);
            SharedPrefUtils.saveString(CommonStrings.userRefreshToken, res.loginResponseModel.refreshToken);

            add(UserDetailsEvent());
          }
        );

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }

  void userDetailsEvent(UserDetailsEvent event, Emitter<LoginState> emit,) async
  {
    try {
      String isLanguageSelected = await SharedPrefUtils.getString(CommonStrings.languageSelected) ?? "";
      add(RememberMeCheckEvent());
      emit(state.copyWith(status: BlocStatus.loading),);
      var response = await userDetailsUseCase.call(params: UseCaseRequestModel());
      response.fold(
              (fail) => emit(
            state.copyWith(
              status: BlocStatus.error,
              errorMsg: fail.message,
            ),
          ),
          (res) {
            if(res.userDetailsResponseModel.isScreenEnable == 1) {
              Screenshots.enable();
            } else {
              Screenshots.disable();
            }
            emit(state.copyWith(
              status: BlocStatus.success,
              userDetailsEntity: res,
              navigateToLanguage: isLanguageSelected.isEmpty ? true : false,
              navigateToDashboardScreen: isLanguageSelected.isNotEmpty ? true :false
            ),);

            UserDetailsResponseModel data = res.userDetailsResponseModel;
            SharedPrefUtils.saveBool(CommonStrings.enableUserLogs, data.isLogEnable == 1);
            SharedPrefUtils.saveString(CommonStrings.username, "${data.username}"); //Change
            SharedPrefUtils.saveString(CommonStrings.firstName, "${data.firstName}");
            SharedPrefUtils.saveString(CommonStrings.lastName, "${data.lastName}");
            SharedPrefUtils.saveString(CommonStrings.name, "${data.firstName} ${data.lastName}");
            SharedPrefUtils.saveString(CommonStrings.userEmail, "${data.userEmail}");
            SharedPrefUtils.saveString(CommonStrings.employeeCode, "${data.employeeCode}");
            SharedPrefUtils.saveString(CommonStrings.circleArea, "${data.circleArea}");
            SharedPrefUtils.saveString(CommonStrings.zone, "${data.zone}");
            SharedPrefUtils.saveString(CommonStrings.contact_number, "");
          }
      );

    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Error: $e');
    }
  }
}