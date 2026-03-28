import 'package:equatable/equatable.dart';
import 'package:flutter_framework/app/core/enums/bloc_status_enum.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/n_ticket_history_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/data/models/recent_ticket_response_model.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/flagged_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/recent_ticket_entity.dart';
import 'package:ops360/app/feature/ticket_details_tab/domain/entities/ticket_details_tab_entity.dart';

class TicketDetailsTabState extends Equatable {
  final BlocStatus ticketHistoryStatus;
  final BlocStatus recentStatus;
  final BlocStatus flaggedStatus;
  final BlocStatus updateCeNameStatus;
  final String errorMsg;
  final String ticketNoFlaggedStatus;
  final bool isGrid;
  final bool isSortEnable;
  final bool isSortAsc;
  final String ticketHistoryTab;
  final String recentTicketTab;
  final List<TicketHistoryData> ticketData;
  final List<TicketHistoryData> sortTicketData;
  final TicketDetailsTabEntity? ticketDetailsTabEntity;
  final FlaggedTicketEntity? flaggedTicketEntity;
  final RecentTicketEntity? recentTicketEntity;
  final List<RecentTicketList> flaggedTickets;
  final List<RecentTicketList> openTickets;
  final String? ceName;

  const TicketDetailsTabState(
      {this.ticketHistoryStatus = BlocStatus.initial,
      this.recentStatus = BlocStatus.initial,
      this.flaggedStatus = BlocStatus.initial,
      this.updateCeNameStatus = BlocStatus.initial,
      this.errorMsg = '',
      this.isGrid = false,
      this.isSortEnable = false,
      this.isSortAsc = false,
      this.ticketNoFlaggedStatus = "",
      this.ticketHistoryTab = "All",
      this.recentTicketTab = "Total Ticket",
      this.ticketDetailsTabEntity,
      this.flaggedTicketEntity,
      this.ceName,
      this.recentTicketEntity,
      this.ticketData = const [],
      this.flaggedTickets = const [],
      this.openTickets = const [],
      this.sortTicketData = const []});

  @override
  List<Object?> get props => [
        ticketDetailsTabEntity,
        recentTicketEntity,
        flaggedStatus,
        recentStatus,
        ticketNoFlaggedStatus,
        isSortEnable,
        isSortAsc,
        openTickets,
        flaggedTickets,
        recentTicketTab,
        errorMsg,
        isGrid,
        ticketHistoryStatus,
        ticketData,
        sortTicketData,
        ticketHistoryTab,
        flaggedTicketEntity,
        ceName,
        updateCeNameStatus
      ];

  TicketDetailsTabState copyWith(
      {BlocStatus? ticketHistoryStatus,
      BlocStatus? recentStatus,
      BlocStatus? flaggedStatus,
      BlocStatus? updateCeNameStatus,
      String? errorMsg,
      bool? isGrid,
      bool? isSortAsc,
      bool? isSortEnable,
      String? ticketNoFlaggedStatus,
      String? ticketHistoryTab,
      String? recentTicketTab,
      List<TicketHistoryData>? ticketData,
      List<TicketHistoryData>? sortTicketData,
      TicketDetailsTabEntity? ticketDetailsTabEntity,
      List<RecentTicketList>? flaggedTickets,
      List<RecentTicketList>? openTickets,
      RecentTicketEntity? recentTicketEntity,
      FlaggedTicketEntity? flaggedTicketEntity,
      String? ceName}) {
    return TicketDetailsTabState(
        ticketDetailsTabEntity:
            ticketDetailsTabEntity ?? this.ticketDetailsTabEntity,
        recentTicketEntity: recentTicketEntity ?? this.recentTicketEntity,
        flaggedStatus: flaggedStatus ?? this.flaggedStatus,
        ticketHistoryStatus: ticketHistoryStatus ?? this.ticketHistoryStatus,
        flaggedTickets: flaggedTickets ?? this.flaggedTickets,
        openTickets: openTickets ?? this.openTickets,
        isSortEnable: isSortEnable ?? this.isSortEnable,
        isSortAsc: isSortAsc ?? this.isSortAsc,
        recentStatus: recentStatus ?? this.recentStatus,
        isGrid: isGrid ?? this.isGrid,
        errorMsg: errorMsg ?? this.errorMsg,
        ticketData: ticketData ?? this.ticketData,
        sortTicketData: sortTicketData ?? this.sortTicketData,
        ticketHistoryTab: ticketHistoryTab ?? this.ticketHistoryTab,
        recentTicketTab: recentTicketTab ?? this.recentTicketTab,
        ticketNoFlaggedStatus:
            ticketNoFlaggedStatus ?? this.ticketNoFlaggedStatus,
        flaggedTicketEntity: flaggedTicketEntity ?? this.flaggedTicketEntity,
        ceName: ceName ?? this.ceName,
        updateCeNameStatus: updateCeNameStatus ?? this.updateCeNameStatus);
  }
}
