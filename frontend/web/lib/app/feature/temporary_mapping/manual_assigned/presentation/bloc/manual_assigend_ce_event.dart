import 'package:equatable/equatable.dart';

class ManualAssignedCeEvent extends Equatable{

  @override
  List<Object?> get props => [];
}

class DateRangeDataEvent extends ManualAssignedCeEvent{
  DateRangeDataEvent();
}

class SecondaryCeDataEvent extends ManualAssignedCeEvent{
  SecondaryCeDataEvent();
}

class CeMappingDetailsEvent extends ManualAssignedCeEvent{
  String? userId;
  CeMappingDetailsEvent({required this.userId});
}

class LoadCeTempMappingFilterEvent extends ManualAssignedCeEvent {
  final String userId;
  LoadCeTempMappingFilterEvent({required this.userId});
}

class FilterTableDataEvent extends ManualAssignedCeEvent {
  final int pageNumber;
  FilterTableDataEvent({required this.pageNumber});
}

class CeTempDetailsEvent extends ManualAssignedCeEvent{
  String? userId;
  CeTempDetailsEvent({required this.userId});
}

class CeTempMappingSelectAtmForMappingEvent extends ManualAssignedCeEvent {
  final String atmId;
  final String userId;
  CeTempMappingSelectAtmForMappingEvent({required this.atmId, required this.userId});
}