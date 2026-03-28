import 'package:equatable/equatable.dart';

class TeamLeaderTranslation extends Equatable {
  final String totalPrice;
  final String quality;
  final String quotationHistory;
  final String unitPrice;
  final String vendorDetailsVendor;
  final String pending;
  final String quotations;
  final String component;

  const TeamLeaderTranslation({
    required this.totalPrice,
    required this.quality,
    required this.quotationHistory,
    required this.unitPrice,
    required this.vendorDetailsVendor,
    required this.pending,
    required this.quotations,
    required this.component,
  });

  @override
  List<Object?> get props => [
        totalPrice,
        quality,
        quotationHistory,
        unitPrice,
        vendorDetailsVendor,
        pending,
        quotations,
        component,
      ];
}
