

import 'package:ops360/app/feature/language/domain/entities/index_of_temporary_mapped_ce_tr.dart';

class IndexOfTemporaryMappedCETranslationModel extends IndexOfTemporaryMappedCETranslation {
  const IndexOfTemporaryMappedCETranslationModel({
    required super.temporaryCECount,
    required super.manageTemporaryCEMapping,
    required super.resetSelectedATMReasonDropdown,
    required super.viewDetails,
    required super.atmMapped,
    required super.ceName,
    required super.initiateMapping,
    required super.upcomingLeaves,
    required super.dateRange,
    required super.address,
    required super.id,
    required super.activeLeaves,
  });

  factory IndexOfTemporaryMappedCETranslationModel.fromJson(Map<String, dynamic> json) {
    return IndexOfTemporaryMappedCETranslationModel(
      temporaryCECount: json['Index-of-temporary-mapped-CE.Temporaray-CE-count'] ?? '',
      manageTemporaryCEMapping: json['Index-of-temporary-mapped-CE.Manage-temporary-CE-Mapping'] ?? '',
      resetSelectedATMReasonDropdown: json["Index-of-temporary-mapped-CE.Reset-selected-ATM's-reason-dropdown"] ?? '',
      viewDetails: json['Index-of-temporary-mapped-CE.view-details'] ?? '',
      atmMapped: json['Index-of-temporary-mapped-CE.ATM-Mapped'] ?? '',
      ceName: json['Index-of-temporary-mapped-CE.CE-name'] ?? '',
      initiateMapping: json['Index-of-temporary-mapped-CE.Initiate-mapping'] ?? '',
      upcomingLeaves: json['Index-of-temporary-mapped-CE.Upcoming-leaves'] ?? '',
      dateRange: json['Index-of-temporary-mapped-CE.Date-range'] ?? '',
      address: json['Index-of-temporary-mapped-CE.address'] ?? '',
      id: json['Index-of-temporary-mapped-CE.ID'] ?? '',
      activeLeaves: json['Index-of-temporary-mapped-CE.Active-leaves'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Index-of-temporary-mapped-CE.Temporaray-CE-count': temporaryCECount,
      'Index-of-temporary-mapped-CE.Manage-temporary-CE-Mapping': manageTemporaryCEMapping,
      "Index-of-temporary-mapped-CE.Reset-selected-ATM's-reason-dropdown": resetSelectedATMReasonDropdown,
      'Index-of-temporary-mapped-CE.view-details': viewDetails,
      'Index-of-temporary-mapped-CE.ATM-Mapped': atmMapped,
      'Index-of-temporary-mapped-CE.CE-name': ceName,
      'Index-of-temporary-mapped-CE.Initiate-mapping': initiateMapping,
      'Index-of-temporary-mapped-CE.Upcoming-leaves': upcomingLeaves,
      'Index-of-temporary-mapped-CE.Date-range': dateRange,
      'Index-of-temporary-mapped-CE.address': address,
      'Index-of-temporary-mapped-CE.ID': id,
      'Index-of-temporary-mapped-CE.Active-leaves': activeLeaves,
    };
  }
}