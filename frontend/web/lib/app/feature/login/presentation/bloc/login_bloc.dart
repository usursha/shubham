import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:ops360/app/core/session_storage/session_storage.dart';
import 'package:ops360/app/feature/login/data/model/sign_in_request_model.dart';
import 'package:ops360/app/feature/login/domain/use_cases/login_usecase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../Utils/Constants/constants.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginUseCase loginUseCase;

  LoginBloc({
    required this.loginUseCase,
  }) : super(
          const LoginState(),
        ) {
    on<LoginClickEvent>(loginClickEvent);
    on<LogoutClickEvent>(logoutClickEvent);
    on<ResetLoginState>(resetLoginState);
  }

  void loginClickEvent(
    LoginClickEvent event,
    Emitter<LoginState> emit,
  ) async {
    try {
      emit(
        state.copyWith(status: BlocStatus.loading),
      );
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      var response = await loginUseCase.call(
          params: UseCaseRequestModel(
              body: signInRequestModelToJson(event.signInRequestModel)));
      response.fold(
        (fail) => emit(
          state.copyWith(
              status: BlocStatus.error,
              errorMsg: fail.message,
              isAuthenticated: false),
        ),
        (res) {
          SessionStorageService.saveAuthToken(res.accessToken);
          // CookieService.setAuthToken(res.accessToken);

          emit(state.copyWith(
              status: BlocStatus.success,
              loginEntity: res,
              isAuthenticated: true));

          String accessToken = res.accessToken;
          String refreshToken = res.refreshToken;
          String userId = res.representation.userDetails.id;
          String userName = res.representation.userDetails.username;
          String userFirstName =
              state.loginEntity!.representation.userDetails.firstName;
          String userLastName =
              state.loginEntity!.representation.userDetails.lastName;
          String userEmail =
              state.loginEntity!.representation.userDetails.email;
          //String message = state.loginEntity!.message;
          print('accessToken $accessToken');
          // print('message_____$message');
          print("refereshToken________ $refreshToken");

          prefs.setString(UserDetails.accessToken, accessToken);
          prefs.setString(UserDetails.refreshToken, refreshToken);
          //prefs.setString(UserDetails.message, value)
          prefs.setString(UserDetails.userId, userId);
          //prefs.setString(UserDetails.message, message);
          prefs.setString(UserDetails.userName, userName);
          prefs.setString(UserDetails.userFirstName, userFirstName);
          prefs.setString(UserDetails.userLastName, userLastName);
          prefs.setString(UserDetails.userEmail, userEmail);
          prefs.setString(UserDetails.userLoginTime, DateTime.now().toString());
        },
      );
    } catch (e) {
      state.copyWith(
          status: BlocStatus.error,
          errorMsg: 'Try Again Later',
          isAuthenticated: false);
    }
  }

  void logoutClickEvent(
    LogoutClickEvent event,
    Emitter<LoginState> emit,
  ) async {
    try {
      print('logout event called');
      emit(
        state.copyWith(logOutStatus: BlocStatus.loading),
      );
      // final SharedPreferences prefs = await SharedPreferences.getInstance();
      // prefs.clear();
      SessionStorageService.clearAuthToken();
      emit(
        state.copyWith(logOutStatus: BlocStatus.success),
      );
      state.copyWith(
        isAuthenticated: false,
      );
    } catch (e) {
      state.copyWith(
          logOutStatus: BlocStatus.error,
          errorMsg: 'Try Again Later',
          isAuthenticated: false);
    }
  }

  void resetLoginState(
    ResetLoginState event,
    Emitter<LoginState> emit,
  ) {
    emit(const LoginState());
  }
}
