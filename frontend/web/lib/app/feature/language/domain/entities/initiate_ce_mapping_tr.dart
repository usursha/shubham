import 'package:equatable/equatable.dart';

class InitiateCEMappingTranslation extends Equatable {
  final String atmMapped;
  final String address;
  final String id;
  final String atmSelected;
  final String ceName;
  final String bank;
  final String city;
  final String siteAddress;
  final String status;
  final String distFromBase;
  final String resetChanges;
  final String area;
  final String filters;
  final String ceMappingSelectCE;
  final String mappingSuccessful;
  final String assignedCE;
  final String exitedDate;
  final String selectExitingExitedCE;
  final String selectAssignedCE;
  final String atmIdBankName;
  final String discardChanges;

  const InitiateCEMappingTranslation({
    required this.atmMapped,
    required this.address,
    required this.id,
    required this.atmSelected,
    required this.ceName,
    required this.bank,
    required this.city,
    required this.siteAddress,
    required this.status,
    required this.distFromBase,
    required this.resetChanges,
    required this.area,
    required this.filters,
    required this.ceMappingSelectCE,
    required this.mappingSuccessful,
    required this.assignedCE,
    required this.exitedDate,
    required this.selectExitingExitedCE,
    required this.selectAssignedCE,
    required this.atmIdBankName,
    required this.discardChanges,
  });

  @override
  List<Object?> get props => [
        atmMapped,
        address,
        id,
        atmSelected,
        ceName,
        bank,
        city,
        siteAddress,
        status,
        distFromBase,
        resetChanges,
        area,
        filters,
        ceMappingSelectCE,
        mappingSuccessful,
        assignedCE,
        exitedDate,
        selectExitingExitedCE,
        selectAssignedCE,
        atmIdBankName,
        discardChanges,
      ];
}