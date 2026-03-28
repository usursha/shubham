import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/atm_details/data/models/adg_filter_vars.dart';
import 'package:ops360/app/feature/atm_details/data/models/adt_filter_vars.dart';
import 'package:ops360/app/feature/atm_details/data/models/photo_video_response_model.dart';
import 'package:ops360/app/feature/atm_details/presentation/widgets/ticket_details_list_item.dart';

class AtmDetailsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ChangeTabEvent extends AtmDetailsEvent {
  final int tabIndex;
  ChangeTabEvent({required this.tabIndex});
}

class ChangeTicketViewEvent extends AtmDetailsEvent {
  final TicketView ticketView;
  ChangeTicketViewEvent({required this.ticketView});
}

class LoadPhotoVideoEvent extends AtmDetailsEvent {
  final String atmId;
  LoadPhotoVideoEvent({required this.atmId});
}

class UpdatePhotoIndexEvent extends AtmDetailsEvent {
  final int selectedIndex;
  final PhotoVideoResponseModel photoVideoResponseModel;
  UpdatePhotoIndexEvent({required this.selectedIndex, required this.photoVideoResponseModel});
}

class SearchPhotoVideoEvent extends AtmDetailsEvent {
  final String searchTerm;
  SearchPhotoVideoEvent({required this.searchTerm});
}

class SortActionEvent extends AtmDetailsEvent {
  final bool enableSort;
  SortActionEvent({required this.enableSort});
}

class SortListActionEvent extends AtmDetailsEvent {
  final bool isNewest;
  SortListActionEvent({required this.isNewest});
}

class GetFiltersEvent extends AtmDetailsEvent {
  final String atmId;
  GetFiltersEvent(this.atmId);
}

class SaveFiltersEvent extends AtmDetailsEvent {
  final ADTFilterVars updatedFilters;
  SaveFiltersEvent(this.updatedFilters);
}

class GetATMTickets extends AtmDetailsEvent {
  final String atmId;
  GetATMTickets(this.atmId);
}

class GetATMTicketsSearchList extends AtmDetailsEvent {
  final String atmId;
  GetATMTicketsSearchList(this.atmId);
}

class ResetPagination extends AtmDetailsEvent {
  ResetPagination();
}

class SelectGalleryFilterEvent extends AtmDetailsEvent {
  final ADGFilterVars selectedFilterVars;
  SelectGalleryFilterEvent(this.selectedFilterVars);
}

class GetAtmDetailsEvent extends AtmDetailsEvent {
  GetAtmDetailsEvent();
}

class GetADFilterDataEvent extends AtmDetailsEvent {
  final String atmId;
  GetADFilterDataEvent({required this.atmId});
}

class GetADGImageDetailsRemarkDateEvent extends AtmDetailsEvent {
  final String atmId;
  final String ticketNumber;
  GetADGImageDetailsRemarkDateEvent({
    required this.atmId,
    required this.ticketNumber,
  });
}

class ChangeADGRemarkDateEvent extends AtmDetailsEvent {
  final String remarkDate;
  ChangeADGRemarkDateEvent({
    required this.remarkDate,
  });
}

class GetADGImageDetailsEvent extends AtmDetailsEvent {
  final String atmId;
  final String ticketNumber;
  final String lastModified;
  GetADGImageDetailsEvent({
    required this.atmId,
    required this.ticketNumber,
    required this.lastModified,
  });
}

class GetADGalleryImageListEvent extends AtmDetailsEvent {
  // final String atmId;
  final String search;
  GetADGalleryImageListEvent({
    // required this.atmId,
    this.search = '',
  });
}

class SetAtmIdAndUserName extends AtmDetailsEvent {
  final String atmId;
  final String username;

  SetAtmIdAndUserName({
    this.atmId = '',
    this.username = '',
  });
}

class AtmDetailsGallerySearchEvent extends AtmDetailsEvent {
  final String search;
  AtmDetailsGallerySearchEvent({
    required this.search,
  });
}

class ADGDetailsRemarkUpdateEvent extends AtmDetailsEvent {
  final String selected;
  ADGDetailsRemarkUpdateEvent({
    required this.selected,
  });
}

class GetADGallerySearchEvent extends AtmDetailsEvent {
  final String search;
  GetADGallerySearchEvent({
    required this.search,
  });
}
