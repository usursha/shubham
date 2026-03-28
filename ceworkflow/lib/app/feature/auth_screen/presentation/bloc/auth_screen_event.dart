
import 'package:equatable/equatable.dart';

class AuthScreenEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CheckDefaultSettingsEvent extends AuthScreenEvent {
  CheckDefaultSettingsEvent();
}

class AppConfigLoadEvent extends AuthScreenEvent {
  AppConfigLoadEvent();
}

