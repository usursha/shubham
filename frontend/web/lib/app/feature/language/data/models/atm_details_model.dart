import '../../domain/entities/atm_details_translation.dart';

class AtmDetailsModel extends AtmDetailsTranslation {
  const AtmDetailsModel({
    required super.atmDetailsAtmId,
    required super.transactionsGraph,
    required super.model,
    required super.bank,
  });

  factory AtmDetailsModel.fromJson(Map<String, dynamic> json) {
    return AtmDetailsModel(
      atmDetailsAtmId: json["ATM-Details.ATM-details-Atm-id"],
      transactionsGraph: json["ATM-Details.Transactions-graph"],
      model: json["ATM-Details.Model"],
      bank: json["ATM-Details.Bank"],
    );
  }
}
