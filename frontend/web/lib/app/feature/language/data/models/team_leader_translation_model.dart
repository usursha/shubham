import '../../domain/entities/team_leader_translation.dart';

class TeamLeaderTranslationModel extends TeamLeaderTranslation {
  const TeamLeaderTranslationModel({
    required super.totalPrice,
    required super.quality,
    required super.quotationHistory,
    required super.unitPrice,
    required super.vendorDetailsVendor,
    required super.pending,
    required super.quotations,
    required super.component,
  });

  factory TeamLeaderTranslationModel.fromJson(Map<String, dynamic> json) {
    return TeamLeaderTranslationModel(
      totalPrice: json["Team-leader.Total-price"],
      quality: json["Team-leader.Quality"],
      quotationHistory: json["Team-leader.Quatation-history"],
      unitPrice: json["Team-leader.Unit-price"],
      vendorDetailsVendor: json["Team-leader.Vendor-details-Vendor"],
      pending: json["Team-leader.Pending"],
      quotations: json["Team-leader.Quotations"],
      component: json["Team-leader.Component"],
    );
  }
}
