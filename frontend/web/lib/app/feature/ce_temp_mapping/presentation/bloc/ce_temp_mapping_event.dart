import 'package:equatable/equatable.dart';

class CeTempMappingEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CeMappingDetailsEvent extends CeTempMappingEvent {
  CeMappingDetailsEvent();
}

class ItemChangeEvent extends CeTempMappingEvent {
  String? selectedItem;

  ItemChangeEvent({required this.selectedItem});
}

class MappingChangeEvent extends CeTempMappingEvent {
  int selectedItem;

  MappingChangeEvent({required this.selectedItem});
}

class ResetButtonEvent extends CeTempMappingEvent {


  ResetButtonEvent();
}
