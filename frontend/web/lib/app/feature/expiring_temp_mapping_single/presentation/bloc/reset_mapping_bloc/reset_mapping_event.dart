part of 'reset_mapping_bloc.dart';

@immutable
sealed class ResetMappingEvent {
  const ResetMappingEvent();
}

class ResetMapping extends ResetMappingEvent {
  final List<String> ceList;
  final String reason;

  const ResetMapping({
    required this.ceList,
    required this.reason,
  });
}

class ExtendMapping extends ResetMappingEvent {
  final List<Map<String, (DateTime, DateTime)>> ceWithNewDates;
  const ExtendMapping({required this.ceWithNewDates});
}

class GetReasonsForResetMapping extends ResetMappingEvent {
  const GetReasonsForResetMapping();
}

class SetSelectedCE extends ResetMappingEvent {
  final List<ActiveLeave> selectedCes;
  const SetSelectedCE({
    required this.selectedCes,
  });
}

class SetSelectedReason extends ResetMappingEvent {
  final String reason;
  const SetSelectedReason({required this.reason});
}
