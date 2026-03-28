part of 'controller_list_bloc.dart';

sealed class ControllerListEvent extends Equatable {
  const ControllerListEvent();
}

class GetAllApiEvent extends ControllerListEvent {
  const GetAllApiEvent();

  @override
  List<Object?> get props => [];
}

class GetControllerListEvent extends ControllerListEvent {
  final String controllerName;
  const GetControllerListEvent(this.controllerName);

  @override
  List<Object?> get props => [controllerName];
}
