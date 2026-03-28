part of 'login_details_cubit.dart';

class LoginDetailsState extends CommonState {
  final LoginDetails? loginDetails;

  const LoginDetailsState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.loginDetails,
  });

  @override
  List<Object?> get props => [status, errorMsg, loginDetails];

  LoginDetailsState copyWith(
      {BlocStatus? status,
      String? errorMsg,
      final LoginDetails? loginDetails}) {
    return LoginDetailsState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      loginDetails: loginDetails ?? this.loginDetails,
    );
  }
}
