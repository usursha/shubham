import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/dashbboard/presentation/bloc/dashboard_bloc.dart';

class CeDetailsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MachinesDataEvent extends CeDetailsEvent{
  MachinesDataEvent();
}

class TicketRaisedEvent extends CeDetailsEvent{
  TicketRaisedEvent();
}

class MtdUptimeEvent extends CeDetailsEvent{
  MtdUptimeEvent();
}

class MtdItemChangeEvent extends CeDetailsEvent{

  String? selectedItem;
  MtdItemChangeEvent({required this.selectedItem});

}

class CmSynopsisDataEvent extends CeDetailsEvent{
  CmSynopsisDataEvent();
}

class ScrollChangeEvent extends CeDetailsEvent{
  double? offset;
  ScrollChangeEvent({required this.offset});
}

class CeNameEvent extends CeDetailsEvent{
  CeNameEvent();
}