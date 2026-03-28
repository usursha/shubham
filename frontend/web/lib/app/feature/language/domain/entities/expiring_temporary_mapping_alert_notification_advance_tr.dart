import 'package:equatable/equatable.dart';

class ExpiringTemporaryMappingAlertNotificationAdvanceTranslation extends Equatable {
  final String dateRange;
  final String ceName;
  final String selectedCE;
  final String id;
  final String extendTemporaryCEMapping;
  final String startDate;
  final String totalCEMapped;
  final String endDate;
  final String resetAll;
  final String extendAll;
  final String address;
  final String totalTemporaryAssignedATM;
  final String viewDetails;

  const ExpiringTemporaryMappingAlertNotificationAdvanceTranslation({
    required this.dateRange,
    required this.ceName,
    required this.selectedCE,
    required this.id,
    required this.extendTemporaryCEMapping,
    required this.startDate,
    required this.totalCEMapped,
    required this.endDate,
    required this.resetAll,
    required this.extendAll,
    required this.address,
    required this.totalTemporaryAssignedATM,
    required this.viewDetails,
  });

  @override
  List<Object?> get props => [
        dateRange,
        ceName,
        selectedCE,
        id,
        extendTemporaryCEMapping,
        startDate,
        totalCEMapped,
        endDate,
        resetAll,
        extendAll,
        address,
        totalTemporaryAssignedATM,
        viewDetails,
      ];
}