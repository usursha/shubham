part of 'bulk_mapping_bloc.dart';

sealed class BulkMappingEvent extends Equatable {
  const BulkMappingEvent();
  @override
  List<Object?> get props => [];
}

/// BM = Bulk Mapping
class BMGetExitedCeListEvent extends BulkMappingEvent {
  final String userName;
  const BMGetExitedCeListEvent(this.userName);
}

/// BM = Bulk Mapping
class BMSelectCeEvent extends BulkMappingEvent {
  final BulkCeUserDetailsModel selectedCe;
  const BMSelectCeEvent(this.selectedCe);
}

// /// BM = Bulk Mapping
// class BMSelectFilterEvent extends BulkMappingEvent {
//   final BMFilterVars selectedFilterVars;
//   const BMSelectFilterEvent(this.selectedFilterVars);
// }

/// BM = Bulk Mapping
class BMGetAllCeUsersEvent extends BulkMappingEvent {
  final String userName;

  const BMGetAllCeUsersEvent(this.userName);
}

/// BM = Bulk Mapping
class BMGetUnMappedAtmsEvent extends BulkMappingEvent {
  final String userName;

  const BMGetUnMappedAtmsEvent(this.userName);
}

/// BM = Bulk Mapping
class BMGetAtmsDistanceEvent extends BulkMappingEvent {
  final UnMappedAtmDistanceEntity unMappedAtmDistanceEntity;
  const BMGetAtmsDistanceEvent({required this.unMappedAtmDistanceEntity});
}

/// BM = Bulk Mapping
class BMAssignAtmsEvent extends BulkMappingEvent {
  final CeMappingPreviewModel ceMappingPreviewModel;
  const BMAssignAtmsEvent({required this.ceMappingPreviewModel});
}

/// BM = Bulk Mapping
class BMAddAtmIntoCurrentCeEvent extends BulkMappingEvent {
  final UnMappedAtmModel atmModel;
  const BMAddAtmIntoCurrentCeEvent(this.atmModel);
}

/// BM = Bulk Mapping
class BMGetFilterDataEvent extends BulkMappingEvent {
  final String userName;
  const BMGetFilterDataEvent(this.userName);
}

/// BM = Bulk Mapping
class BMSetPreviewCeMappingEvent extends BulkMappingEvent {
  const BMSetPreviewCeMappingEvent();
}

/// BM = Bulk Mapping
class BMSearchAndFilterAtmsEvent extends BulkMappingEvent {
  final String? search;
  final BMFilterVars? selectedFilterVars;

  const BMSearchAndFilterAtmsEvent({this.search, this.selectedFilterVars});
}
