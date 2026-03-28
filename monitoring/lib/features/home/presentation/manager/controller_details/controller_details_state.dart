part of 'controller_details_bloc.dart';

class ControllerDetailsState extends CommonState {
  final List<ApiModel> apiModelList;

  const ControllerDetailsState({
    super.status = BlocStatus.initial,
    super.errorMsg = '',
    required this.apiModelList,
  });

  @override
  List<Object?> get props => [status, errorMsg, apiModelList];

  ControllerDetailsState copyWith(
      {BlocStatus? status, String? errorMsg, final List<ApiModel>? apiModel}) {
    return ControllerDetailsState(
      status: status ?? super.status,
      errorMsg: errorMsg ?? '',
      apiModelList: apiModel ?? [],
    );
  }
}
