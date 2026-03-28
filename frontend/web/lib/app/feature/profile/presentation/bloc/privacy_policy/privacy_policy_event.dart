part of 'privacy_policy_bloc.dart';

@freezed
sealed class PrivacyPolicyEvent with _$PrivacyPolicyEvent {
  const factory PrivacyPolicyEvent.fetch() = _Fetch;
}