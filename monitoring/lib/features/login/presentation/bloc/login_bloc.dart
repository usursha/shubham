import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:monitoring/features/login/data/model/sign_in_request_model.dart';
import 'package:monitoring/features/login/domain/use_cases/login_usecase.dart';
import 'package:monitoring/features/login/domain/use_cases/logout_usecase.dart';
import 'package:monitoring/utils/constants/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase loginUseCase;
  final LogoutUseCase logoutUseCase;

  LoginBloc({
    required this.loginUseCase,
    required this.logoutUseCase,
  }) : super(
          const LoginState(),
        ) {
    on<LoginClickEvent>(loginClickEvent);
    on<LogoutClickEvent>(onLogout);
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
            message: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
            status: BlocStatus.success,
            loginEntity: res,
          ));

          String accessToken = res.accessToken;
          String refreshToken = res.refreshToken;

          print('accessToken $accessToken');
          print("refereshToken________ $refreshToken");

          prefs.setBool(User.isLoggedIn, true);
          prefs.setString(User.accessToken, accessToken);
          prefs.setString(User.refreshToken, refreshToken);
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, message: 'Try Again Later');
    }
  }

  void onLogout(LogoutClickEvent event, Emitter<LoginState> emit) async {
    try {
      emit(
        state.copyWith(status: BlocStatus.loading),
      );
      final SharedPreferences prefs = await SharedPreferences.getInstance();

      String refreshToken = prefs.getString(User.refreshToken) ?? '';

      Map<String, String> requestBody = {
        "refreshToken": refreshToken,
      };

      var response = await logoutUseCase.call(
          params: UseCaseRequestModel(body: json.encode(requestBody)));
      response.fold(
        (fail) => emit(
          state.copyWith(
            status: BlocStatus.error,
            message: fail.message,
          ),
        ),
        (res) {
          emit(state.copyWith(
            status: BlocStatus.success,
            message: res.message,
          ));

          prefs.setBool(User.isLoggedIn, false);
          prefs.remove(User.accessToken);
          prefs.remove(User.refreshToken);
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, message: 'Try Again Later');
    }
  }
}
