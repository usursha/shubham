part of 'controller_list_bloc.dart';

class ControllerListState extends CommonState {
  final List<ControllerModel> controllerModelList;

  const ControllerListState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    required this.controllerModelList,
  });

  @override
  List<Object?> get props => [status, errorMsg, controllerModelList];

  ControllerListState copyWith(
      {BlocStatus? status,
      String? errorMsg,
      final List<ControllerModel>? controllerModel}) {
    return ControllerListState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      controllerModelList: controllerModel ?? [],
    );
  }
}
