part of 'controller_details_bloc.dart';

sealed class ControllerDetailsEvent extends Equatable {
  const ControllerDetailsEvent();
}

class GetControllerDetailsEvent extends ControllerDetailsEvent {
  final String controllerName;
  final String userName;
  const GetControllerDetailsEvent(
      {required this.controllerName, required this.userName});

  @override
  List<Object?> get props => [controllerName, userName];
}
