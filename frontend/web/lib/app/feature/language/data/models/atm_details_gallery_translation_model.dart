import 'package:ops360/app/feature/language/domain/entities/atm_details_gallery_translation.dart';

class ATMDetailsGalleryTranslationModel extends ATMDetailsGalleryTranslation {
  const ATMDetailsGalleryTranslationModel({
    required super.owner,
    required super.bank,
    required super.ticketAging,
    required super.mtdTxnPerformance,
    required super.grade,
    required super.sort,
    required super.status,
    required super.uptimeTrend,
    required super.filter,
  });

  factory ATMDetailsGalleryTranslationModel.fromJson(
      Map<String, dynamic> json) {
    return ATMDetailsGalleryTranslationModel(
      owner: json['Index-of-ATM-ATM-details-Gallery.Owner'] ?? '',
      bank: json['Index-of-ATM-ATM-details-Gallery.Bank'] ?? '',
      ticketAging: json['Index-of-ATM-ATM-details-Gallery.Ticket-aging'] ?? '',
      mtdTxnPerformance:
          json['Index-of-ATM-ATM-details-Gallery.MTD-Txn-performance'] ?? '',
      grade: json['Index-of-ATM-ATM-details-Gallery.Grade'] ?? '',
      sort: json['Index-of-ATM-ATM-details-Gallery.Sort'] ?? '',
      status: json['Index-of-ATM-ATM-details-Gallery.Status'] ?? '',
      uptimeTrend: json['Index-of-ATM-ATM-details-Gallery.Uptime-trend'] ?? '',
      filter: json['Index-of-ATM-ATM-details-Gallery.Filter'] ?? '',
    );
  }
}
