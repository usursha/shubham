import 'package:equatable/equatable.dart';

class CeMappingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadCEsEvent extends CeMappingEvent {
  LoadCEsEvent();
}

class LoadMappingCEsEvent extends CeMappingEvent {
  final String ceName;
  LoadMappingCEsEvent({required this.ceName});
}

class ExitedCeChangeEvent extends CeMappingEvent {
  final String ceName;
  ExitedCeChangeEvent({required this.ceName});
}

class MappingCeChangeEvent extends CeMappingEvent {
  final String ceName;
  MappingCeChangeEvent({required this.ceName});
}

class ATMsLoadEvent extends CeMappingEvent {
  final String ceName;
  ATMsLoadEvent({required this.ceName});
}

class ClearCeMappingEvent extends CeMappingEvent {
  ClearCeMappingEvent();
}

class ResetATMListEvent extends CeMappingEvent {
  ResetATMListEvent();
}

class SaveSelectedAtmEvent extends CeMappingEvent {
  final List<String> selectedAtm;
  SaveSelectedAtmEvent({required this.selectedAtm});
}

class SubmitCeMappingEvent extends CeMappingEvent {
  final String exitedCe;
  final String mappingCe;
  final String atmList;
  SubmitCeMappingEvent(
      {required this.exitedCe, required this.mappingCe, required this.atmList});
}
