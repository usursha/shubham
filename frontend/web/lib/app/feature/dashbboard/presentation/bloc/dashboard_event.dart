import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/dashbboard/presentation/bloc/dashboard_bloc.dart';

class DashboardEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class MachinesDataEvent extends DashboardEvent {
  MachinesDataEvent();
}

class TicketRaisedEvent extends DashboardEvent {
  TicketRaisedEvent();
}

class MtdUptimeEvent extends DashboardEvent {
  MtdUptimeEvent();
}

class MtdItemChangeEvent extends DashboardEvent {
  String? selectedItem;
  MtdItemChangeEvent({required this.selectedItem});
}

class CmSynopsisDataEvent extends DashboardEvent {
  CmSynopsisDataEvent();
}

class ScrollChangeEvent extends DashboardEvent {
  double? offset;
  ScrollChangeEvent({required this.offset});
}

class CeNameEvent extends DashboardEvent {
  CeNameEvent();
}

class GetDashboardTargetMTDChartEvent extends DashboardEvent {
  GetDashboardTargetMTDChartEvent();
}
