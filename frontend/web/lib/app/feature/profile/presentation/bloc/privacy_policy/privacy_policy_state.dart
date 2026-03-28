part of 'privacy_policy_bloc.dart';

@freezed
sealed class PrivacyPolicyState with _$PrivacyPolicyState {
  const factory PrivacyPolicyState({
    @Default(BlocStatus.initial) BlocStatus status,
    @Default(null) PrivacyPolicy? privacyPolicy,
  }) = _PrivacyPolicyState;
}
 