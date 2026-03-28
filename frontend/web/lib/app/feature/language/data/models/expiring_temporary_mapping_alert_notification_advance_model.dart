import 'package:ops360/app/feature/language/domain/entities/expiring_temporary_mapping_alert_notification_advance_tr.dart';

class ExpiringTemporaryMappingAlertNotificationAdvanceTranslationModel
    extends ExpiringTemporaryMappingAlertNotificationAdvanceTranslation {
  const ExpiringTemporaryMappingAlertNotificationAdvanceTranslationModel({
    required super.dateRange,
    required super.ceName,
    required super.selectedCE,
    required super.id,
    required super.extendTemporaryCEMapping,
    required super.startDate,
    required super.totalCEMapped,
    required super.endDate,
    required super.resetAll,
    required super.extendAll,
    required super.address,
    required super.totalTemporaryAssignedATM,
    required super.viewDetails,
  });

  factory ExpiringTemporaryMappingAlertNotificationAdvanceTranslationModel.fromJson(
      Map<String, dynamic> json) {
    return ExpiringTemporaryMappingAlertNotificationAdvanceTranslationModel(
      dateRange: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.date-range'] ??
          '',
      ceName: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.CE-name'] ??
          '',
      selectedCE: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.Selected-CE'] ??
          '',
      id: json['Expiring-temporary-mapping-Alert-notification-Advance.id'] ??
          '',
      extendTemporaryCEMapping: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.Extend-temporary-CE-mapping'] ??
          '',
      startDate: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.start-date'] ??
          '',
      totalCEMapped: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.total-CE-mapped'] ??
          '',
      endDate: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.end-date'] ??
          '',
      resetAll: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.reset-all'] ??
          '',
      extendAll: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.extend-all'] ??
          '',
      address: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.address'] ??
          '',
      totalTemporaryAssignedATM: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.total-temporary-assigned-atm'] ??
          '',
      viewDetails: json[
              'Expiring-temporary-mapping-Alert-notification-Advance.View-details'] ??
          '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Expiring-temporary-mapping-Alert-notification-Advance.date-range':
          dateRange,
      'Expiring-temporary-mapping-Alert-notification-Advance.CE-name': ceName,
      'Expiring-temporary-mapping-Alert-notification-Advance.Selected-CE':
          selectedCE,
      'Expiring-temporary-mapping-Alert-notification-Advance.id': id,
      'Expiring-temporary-mapping-Alert-notification-Advance.Extend-temporary-CE-mapping':
          extendTemporaryCEMapping,
      'Expiring-temporary-mapping-Alert-notification-Advance.start-date':
          startDate,
      'Expiring-temporary-mapping-Alert-notification-Advance.total-CE-mapped':
          totalCEMapped,
      'Expiring-temporary-mapping-Alert-notification-Advance.end-date': endDate,
      'Expiring-temporary-mapping-Alert-notification-Advance.reset-all':
          resetAll,
      'Expiring-temporary-mapping-Alert-notification-Advance.extend-all':
          extendAll,
      'Expiring-temporary-mapping-Alert-notification-Advance.address': address,
      'Expiring-temporary-mapping-Alert-notification-Advance.total-temporary-assigned-atm':
          totalTemporaryAssignedATM,
      'Expiring-temporary-mapping-Alert-notification-Advance.View-details':
          viewDetails,
    };
  }
}
