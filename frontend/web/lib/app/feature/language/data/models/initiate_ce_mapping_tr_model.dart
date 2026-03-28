import 'package:ops360/app/feature/language/domain/entities/initiate_ce_mapping_tr.dart';

class InitiateCEMappingTranslationModel extends InitiateCEMappingTranslation {
  const InitiateCEMappingTranslationModel({
    required super.atmMapped,
    required super.address,
    required super.id,
    required super.atmSelected,
    required super.ceName,
    required super.bank,
    required super.city,
    required super.siteAddress,
    required super.status,
    required super.distFromBase,
    required super.resetChanges,
    required super.area,
    required super.filters,
    required super.ceMappingSelectCE,
    required super.mappingSuccessful,
    required super.assignedCE,
    required super.exitedDate,
    required super.selectExitingExitedCE,
    required super.selectAssignedCE,
    required super.atmIdBankName,
    required super.discardChanges,
  });

  factory InitiateCEMappingTranslationModel.fromJson(Map<String, dynamic> json) {
    return InitiateCEMappingTranslationModel(
      atmMapped: json['Initiate-CE-Mapping.ATM-Mapped'] ?? '',
      address: json['Initiate-CE-Mapping.Address'] ?? '',
      id: json['Initiate-CE-Mapping.ID'] ?? '',
      atmSelected: json['Initiate-CE-Mapping.ATM-Selected'] ?? '',
      ceName: json['Initiate-CE-Mapping.CE-name'] ?? '',
      bank: json['Initiate-CE-Mapping.Bank'] ?? '',
      city: json['Initiate-CE-Mapping.city'] ?? '',
      siteAddress: json['Initiate-CE-Mapping.Site-Address'] ?? '',
      status: json['Initiate-CE-Mapping.Status'] ?? '',
      distFromBase: json['Initiate-CE-Mapping.Dist-from-base'] ?? '',
      resetChanges: json['Initiate-CE-Mapping.Reset-changes'] ?? '',
      area: json['Initiate-CE-Mapping.Area'] ?? '',
      filters: json['Initiate-CE-Mapping.Filters'] ?? '',
      ceMappingSelectCE: json['Initiate-CE-Mapping.CE-Mapping-Select-CE'] ?? '',
      mappingSuccessful: json['Initiate-CE-Mapping.Mapping-successful'] ?? '',
      assignedCE: json['Initiate-CE-Mapping.Assigned-CE'] ?? '',
      exitedDate: json['Initiate-CE-Mapping.Exited-date'] ?? '',
      selectExitingExitedCE: json['Initiate-CE-Mapping.Select-exiting-exited-CE'] ?? '',
      selectAssignedCE: json['Initiate-CE-Mapping.Select-assigned-CE'] ?? '',
      atmIdBankName: json['Initiate-CE-Mapping.ATM-ID-Bank-Name'] ?? '',
      discardChanges: json['Initiate-CE-Mapping.Discard-changes'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Initiate-CE-Mapping.ATM-Mapped': atmMapped,
      'Initiate-CE-Mapping.Address': address,
      'Initiate-CE-Mapping.ID': id,
      'Initiate-CE-Mapping.ATM-Selected': atmSelected,
      'Initiate-CE-Mapping.CE-name': ceName,
      'Initiate-CE-Mapping.Bank': bank,
      'Initiate-CE-Mapping.city': city,
      'Initiate-CE-Mapping.Site-Address': siteAddress,
      'Initiate-CE-Mapping.Status': status,
      'Initiate-CE-Mapping.Dist-from-base': distFromBase,
      'Initiate-CE-Mapping.Reset-changes': resetChanges,
      'Initiate-CE-Mapping.Area': area,
      'Initiate-CE-Mapping.Filters': filters,
      'Initiate-CE-Mapping.CE-Mapping-Select-CE': ceMappingSelectCE,
      'Initiate-CE-Mapping.Mapping-successful': mappingSuccessful,
      'Initiate-CE-Mapping.Assigned-CE': assignedCE,
      'Initiate-CE-Mapping.Exited-date': exitedDate,
      'Initiate-CE-Mapping.Select-exiting-exited-CE': selectExitingExitedCE,
      'Initiate-CE-Mapping.Select-assigned-CE': selectAssignedCE,
      'Initiate-CE-Mapping.ATM-ID-Bank-Name': atmIdBankName,
      'Initiate-CE-Mapping.Discard-changes': discardChanges,
    };
  }
}