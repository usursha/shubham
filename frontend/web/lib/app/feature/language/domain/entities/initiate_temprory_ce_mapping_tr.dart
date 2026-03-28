import 'package:equatable/equatable.dart';

class InitiateTemporaryCEMappingTranslation extends Equatable {
  final String pagginationCount;
  final String siteAddress;
  final String autoAssign;
  final String assignedCE;
  final String disFromBase;
  final String temporaryCEMapping;
  final String secondaryMappedCe;
  final String dateRange;
  final String atmSelected;
  final String selectCEForMapping;
  final String bulkMapping;
  final String modify;
  final String atmID;
  final String status;
  final String manualAssign;
  final String assign;
  final String discardChanges;
  final String reassignMode;
  final String resetChanges;
  final String reAssignMode;
  final String bankName;
  final String selectAssignedCE;
  final String ceDropDown;
  final String reset;
  final String mappingSuccessful;
  final String name;
  final String address;
  final String mappedTotalCEAvailable;
  final String id;
  final String ceName;
  final String assigned;
  final String remaining;

  const InitiateTemporaryCEMappingTranslation({
    required this.pagginationCount,
    required this.siteAddress,
    required this.autoAssign,
    required this.assignedCE,
    required this.disFromBase,
    required this.temporaryCEMapping,
    required this.secondaryMappedCe,
    required this.dateRange,
    required this.atmSelected,
    required this.selectCEForMapping,
    required this.bulkMapping,
    required this.modify,
    required this.atmID,
    required this.status,
    required this.manualAssign,
    required this.assign,
    required this.discardChanges,
    required this.reassignMode,
    required this.resetChanges,
    required this.reAssignMode,
    required this.bankName,
    required this.selectAssignedCE,
    required this.ceDropDown,
    required this.reset,
    required this.mappingSuccessful,
    required this.name,
    required this.address,
    required this.mappedTotalCEAvailable,
    required this.id,
    required this.ceName,
    required this.assigned,
    required this.remaining,
  });

  @override
  List<Object?> get props => [
        pagginationCount,
        siteAddress,
        autoAssign,
        assignedCE,
        disFromBase,
        temporaryCEMapping,
        secondaryMappedCe,
        dateRange,
        atmSelected,
        selectCEForMapping,
        bulkMapping,
        modify,
        atmID,
        status,
        manualAssign,
        assign,
        discardChanges,
        reassignMode,
        resetChanges,
        reAssignMode,
        bankName,
        selectAssignedCE,
        ceDropDown,
        reset,
        mappingSuccessful,
        name,
        address,
        mappedTotalCEAvailable,
        id,
        ceName,
        assigned,
        remaining,
      ];
}