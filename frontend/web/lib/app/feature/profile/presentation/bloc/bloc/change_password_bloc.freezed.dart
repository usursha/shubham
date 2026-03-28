// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'change_password_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChangePasswordEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ChangePasswordEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChangePasswordEvent()';
  }
}

/// @nodoc
class $ChangePasswordEventCopyWith<$Res> {
  $ChangePasswordEventCopyWith(
      ChangePasswordEvent _, $Res Function(ChangePasswordEvent) __);
}

/// @nodoc

class _VerifyUser implements ChangePasswordEvent {
  const _VerifyUser({required this.useCaseRequestModel});

  final UseCaseRequestModel useCaseRequestModel;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$VerifyUserCopyWith<_VerifyUser> get copyWith =>
      __$VerifyUserCopyWithImpl<_VerifyUser>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _VerifyUser &&
            (identical(other.useCaseRequestModel, useCaseRequestModel) ||
                other.useCaseRequestModel == useCaseRequestModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, useCaseRequestModel);

  @override
  String toString() {
    return 'ChangePasswordEvent.verifyPassword(useCaseRequestModel: $useCaseRequestModel)';
  }
}

/// @nodoc
abstract mixin class _$VerifyUserCopyWith<$Res>
    implements $ChangePasswordEventCopyWith<$Res> {
  factory _$VerifyUserCopyWith(
          _VerifyUser value, $Res Function(_VerifyUser) _then) =
      __$VerifyUserCopyWithImpl;
  @useResult
  $Res call({UseCaseRequestModel useCaseRequestModel});
}

/// @nodoc
class __$VerifyUserCopyWithImpl<$Res> implements _$VerifyUserCopyWith<$Res> {
  __$VerifyUserCopyWithImpl(this._self, this._then);

  final _VerifyUser _self;
  final $Res Function(_VerifyUser) _then;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? useCaseRequestModel = null,
  }) {
    return _then(_VerifyUser(
      useCaseRequestModel: null == useCaseRequestModel
          ? _self.useCaseRequestModel
          : useCaseRequestModel // ignore: cast_nullable_to_non_nullable
              as UseCaseRequestModel,
    ));
  }
}

/// @nodoc

class _UpdatePassword implements ChangePasswordEvent {
  const _UpdatePassword({required this.useCaseRequestModel});

  final UseCaseRequestModel useCaseRequestModel;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdatePasswordCopyWith<_UpdatePassword> get copyWith =>
      __$UpdatePasswordCopyWithImpl<_UpdatePassword>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpdatePassword &&
            (identical(other.useCaseRequestModel, useCaseRequestModel) ||
                other.useCaseRequestModel == useCaseRequestModel));
  }

  @override
  int get hashCode => Object.hash(runtimeType, useCaseRequestModel);

  @override
  String toString() {
    return 'ChangePasswordEvent.updatePassword(useCaseRequestModel: $useCaseRequestModel)';
  }
}

/// @nodoc
abstract mixin class _$UpdatePasswordCopyWith<$Res>
    implements $ChangePasswordEventCopyWith<$Res> {
  factory _$UpdatePasswordCopyWith(
          _UpdatePassword value, $Res Function(_UpdatePassword) _then) =
      __$UpdatePasswordCopyWithImpl;
  @useResult
  $Res call({UseCaseRequestModel useCaseRequestModel});
}

/// @nodoc
class __$UpdatePasswordCopyWithImpl<$Res>
    implements _$UpdatePasswordCopyWith<$Res> {
  __$UpdatePasswordCopyWithImpl(this._self, this._then);

  final _UpdatePassword _self;
  final $Res Function(_UpdatePassword) _then;

  /// Create a copy of ChangePasswordEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? useCaseRequestModel = null,
  }) {
    return _then(_UpdatePassword(
      useCaseRequestModel: null == useCaseRequestModel
          ? _self.useCaseRequestModel
          : useCaseRequestModel // ignore: cast_nullable_to_non_nullable
              as UseCaseRequestModel,
    ));
  }
}

/// @nodoc

class _ResetState implements ChangePasswordEvent {
  const _ResetState();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ResetState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ChangePasswordEvent.resetState()';
  }
}

/// @nodoc
mixin _$ChangePasswordState {
  BlocStatus get verifyUser;
  BlocStatus get updatePasswordUser;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChangePasswordStateCopyWith<ChangePasswordState> get copyWith =>
      _$ChangePasswordStateCopyWithImpl<ChangePasswordState>(
          this as ChangePasswordState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChangePasswordState &&
            (identical(other.verifyUser, verifyUser) ||
                other.verifyUser == verifyUser) &&
            (identical(other.updatePasswordUser, updatePasswordUser) ||
                other.updatePasswordUser == updatePasswordUser));
  }

  @override
  int get hashCode => Object.hash(runtimeType, verifyUser, updatePasswordUser);

  @override
  String toString() {
    return 'ChangePasswordState(verifyUser: $verifyUser, updatePasswordUser: $updatePasswordUser)';
  }
}

/// @nodoc
abstract mixin class $ChangePasswordStateCopyWith<$Res> {
  factory $ChangePasswordStateCopyWith(
          ChangePasswordState value, $Res Function(ChangePasswordState) _then) =
      _$ChangePasswordStateCopyWithImpl;
  @useResult
  $Res call({BlocStatus verifyUser, BlocStatus updatePasswordUser});
}

/// @nodoc
class _$ChangePasswordStateCopyWithImpl<$Res>
    implements $ChangePasswordStateCopyWith<$Res> {
  _$ChangePasswordStateCopyWithImpl(this._self, this._then);

  final ChangePasswordState _self;
  final $Res Function(ChangePasswordState) _then;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? verifyUser = null,
    Object? updatePasswordUser = null,
  }) {
    return _then(_self.copyWith(
      verifyUser: null == verifyUser
          ? _self.verifyUser
          : verifyUser // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      updatePasswordUser: null == updatePasswordUser
          ? _self.updatePasswordUser
          : updatePasswordUser // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
    ));
  }
}

/// @nodoc

class _Initial implements ChangePasswordState {
  const _Initial(
      {this.verifyUser = BlocStatus.initial,
      this.updatePasswordUser = BlocStatus.initial});

  @override
  @JsonKey()
  final BlocStatus verifyUser;
  @override
  @JsonKey()
  final BlocStatus updatePasswordUser;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InitialCopyWith<_Initial> get copyWith =>
      __$InitialCopyWithImpl<_Initial>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Initial &&
            (identical(other.verifyUser, verifyUser) ||
                other.verifyUser == verifyUser) &&
            (identical(other.updatePasswordUser, updatePasswordUser) ||
                other.updatePasswordUser == updatePasswordUser));
  }

  @override
  int get hashCode => Object.hash(runtimeType, verifyUser, updatePasswordUser);

  @override
  String toString() {
    return 'ChangePasswordState(verifyUser: $verifyUser, updatePasswordUser: $updatePasswordUser)';
  }
}

/// @nodoc
abstract mixin class _$InitialCopyWith<$Res>
    implements $ChangePasswordStateCopyWith<$Res> {
  factory _$InitialCopyWith(_Initial value, $Res Function(_Initial) _then) =
      __$InitialCopyWithImpl;
  @override
  @useResult
  $Res call({BlocStatus verifyUser, BlocStatus updatePasswordUser});
}

/// @nodoc
class __$InitialCopyWithImpl<$Res> implements _$InitialCopyWith<$Res> {
  __$InitialCopyWithImpl(this._self, this._then);

  final _Initial _self;
  final $Res Function(_Initial) _then;

  /// Create a copy of ChangePasswordState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? verifyUser = null,
    Object? updatePasswordUser = null,
  }) {
    return _then(_Initial(
      verifyUser: null == verifyUser
          ? _self.verifyUser
          : verifyUser // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
      updatePasswordUser: null == updatePasswordUser
          ? _self.updatePasswordUser
          : updatePasswordUser // ignore: cast_nullable_to_non_nullable
              as BlocStatus,
    ));
  }
}

// dart format on
