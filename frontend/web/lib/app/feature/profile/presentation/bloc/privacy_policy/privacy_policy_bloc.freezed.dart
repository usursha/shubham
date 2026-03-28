// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'privacy_policy_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrivacyPolicyEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PrivacyPolicyEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PrivacyPolicyEvent()';
  }
}

/// @nodoc
class $PrivacyPolicyEventCopyWith<$Res> {
  $PrivacyPolicyEventCopyWith(
      PrivacyPolicyEvent _, $Res Function(PrivacyPolicyEvent) __);
}

/// @nodoc

class _Fetch implements PrivacyPolicyEvent {
  const _Fetch();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _Fetch);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PrivacyPolicyEvent.fetch()';
  }
}

/// @nodoc
mixin _$PrivacyPolicyState {
  BlocStatus get status;
  PrivacyPolicy? get privacyPolicy;

  /// Create a copy of PrivacyPolicyState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PrivacyPolicyStateCopyWith<PrivacyPolicyState> get copyWith =>
      _$PrivacyPolicyStateCopyWithImpl<PrivacyPolicyState>(
          this as PrivacyPolicyState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PrivacyPolicyState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.privacyPolicy, privacyPolicy) ||
                other.privacyPolicy == privacyPolicy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, privacyPolicy);

  @override
  String toString() {
    return 'PrivacyPolicyState(status: $status, privacyPolicy: $privacyPolicy)';
  }
}

/// @nodoc
abstract mixin class $PrivacyPolicyStateCopyWith<$Res> {
  factory $PrivacyPolicyStateCopyWith(
          PrivacyPolicyState value, $Res Function(PrivacyPolicyState) _then) =
      _$PrivacyPolicyStateCopyWithImpl;
  @useResult
  $Res call({BlocStatus status, PrivacyPolicy? privacyPolicy});
}

/// @nodoc
class _$PrivacyPolicyStateCopyWithImpl<$Res>
    implements $PrivacyPolicyStateCopyWith<$Res> {
  _$PrivacyPolicyStateCopyWithImpl(this._self, this._then);

  final PrivacyPolicyState _self;
  final $Res Function(PrivacyPolicyState) _then;

  /// Create a copy of PrivacyPolicyState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? privacyPolicy = freezed,
  }) {
    return _then(_self.copyWith(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      privacyPolicy: freezed == privacyPolicy
          ? _self.privacyPolicy
          : privacyPolicy // ignore: cast_nullable_to_non_nullable
              as PrivacyPolicy?,
    ));
  }
}

/// @nodoc

class _PrivacyPolicyState implements PrivacyPolicyState {
  const _PrivacyPolicyState(
      {this.status = BlocStatus.initial, this.privacyPolicy = null});

  @override
  @JsonKey()
  final BlocStatus status;
  @override
  @JsonKey()
  final PrivacyPolicy? privacyPolicy;

  /// Create a copy of PrivacyPolicyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$PrivacyPolicyStateCopyWith<_PrivacyPolicyState> get copyWith =>
      __$PrivacyPolicyStateCopyWithImpl<_PrivacyPolicyState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _PrivacyPolicyState &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.privacyPolicy, privacyPolicy) ||
                other.privacyPolicy == privacyPolicy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status, privacyPolicy);

  @override
  String toString() {
    return 'PrivacyPolicyState(status: $status, privacyPolicy: $privacyPolicy)';
  }
}

/// @nodoc
abstract mixin class _$PrivacyPolicyStateCopyWith<$Res>
    implements $PrivacyPolicyStateCopyWith<$Res> {
  factory _$PrivacyPolicyStateCopyWith(
          _PrivacyPolicyState value, $Res Function(_PrivacyPolicyState) _then) =
      __$PrivacyPolicyStateCopyWithImpl;
  @override
  @useResult
  $Res call({BlocStatus status, PrivacyPolicy? privacyPolicy});
}

/// @nodoc
class __$PrivacyPolicyStateCopyWithImpl<$Res>
    implements _$PrivacyPolicyStateCopyWith<$Res> {
  __$PrivacyPolicyStateCopyWithImpl(this._self, this._then);

  final _PrivacyPolicyState _self;
  final $Res Function(_PrivacyPolicyState) _then;

  /// Create a copy of PrivacyPolicyState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
    Object? privacyPolicy = freezed,
  }) {
    return _then(_PrivacyPolicyState(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      privacyPolicy: freezed == privacyPolicy
          ? _self.privacyPolicy
          : privacyPolicy // ignore: cast_nullable_to_non_nullable
              as PrivacyPolicy?,
    ));
  }
}

// dart format on
