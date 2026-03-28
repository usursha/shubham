import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:flutter_framework/app/core/model/use_case_request_model.dart';
import 'package:monitoring/core/common_state.dart';
import 'package:monitoring/features/home/data/models/loginDetails.dart';
import 'package:monitoring/features/home/domain/use_cases/login_details_uc.dart';

part 'login_details_state.dart';

class LoginDetailsCubit extends Cubit<LoginDetailsState> {
  final LoginDetailsUseCase loginDetailsUseCase;
  LoginDetailsCubit({required this.loginDetailsUseCase})
      : super(const LoginDetailsState(status: BlocStatus.initial));

  void getLoginDetails() async {
    print("Login Details Called");
    try {
      emit.call(state.copyWith(status: BlocStatus.loading));

      var response =
          await loginDetailsUseCase.call(params: UseCaseRequestModel());

      response.fold(
        (fail) => emit.call(
          state.copyWith(
            status: BlocStatus.error,
            errorMsg: fail.message,
          ),
        ),
        (res) {
          emit.call(state.copyWith(
            status: BlocStatus.success,
            loginDetails: res,
          ));
        },
      );
    } catch (e) {
      state.copyWith(status: BlocStatus.error, errorMsg: 'Try Again Later');
    }
  }
}
