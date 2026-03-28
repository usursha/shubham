part of 'ce_details_bloc.dart';

sealed class IndexOfCEDetailsEvent extends Equatable {
  const IndexOfCEDetailsEvent();

  @override
  List<Object?> get props => [];
}

class SetCE extends IndexOfCEDetailsEvent {
  final String userId;
  const SetCE(this.userId);
}

class GetCEATMFilters extends IndexOfCEDetailsEvent {
  const GetCEATMFilters();
}

class UpdateCEATMFilterSelection extends IndexOfCEDetailsEvent {
  final CEATMFilterSelection value;
  const UpdateCEATMFilterSelection(this.value);
}

class GetCEATMs extends IndexOfCEDetailsEvent {
  const GetCEATMs();
}

class GetCEATMSearchData extends IndexOfCEDetailsEvent {
  const GetCEATMSearchData();
}

class GetCESumamry extends IndexOfCEDetailsEvent {
  const GetCESumamry();
}


class ResetState extends IndexOfCEDetailsEvent {
  const ResetState();
}
