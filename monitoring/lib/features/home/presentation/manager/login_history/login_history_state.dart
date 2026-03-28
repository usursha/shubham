part of 'login_history_cubit.dart';

class LoginHistoryState extends CommonState {
  final List<LoginHistory>? loginHistory;

  const LoginHistoryState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    this.loginHistory,
  });

  @override
  List<Object?> get props => [status, errorMsg, loginHistory];

  int highestUserCount() => loginHistory!
      .reduce((current, next) =>
          current.highestUserLoginCount > next.highestUserLoginCount
              ? current
              : next)
      .highestUserLoginCount;

  LoginHistoryState copyWith(
      {BlocStatus? status,
      String? errorMsg,
      final List<LoginHistory>? loginHistory}) {
    return LoginHistoryState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      loginHistory: loginHistory ?? this.loginHistory,
    );
  }
}
