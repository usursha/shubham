import 'package:equatable/equatable.dart';

class AtmDetailsTranslation extends Equatable {
  final String atmDetailsAtmId;
  final String transactionsGraph;
  final String model;
  final String bank;

  const AtmDetailsTranslation({
    required this.atmDetailsAtmId,
    required this.transactionsGraph,
    required this.model,
    required this.bank,
  });

  @override
  List<Object?> get props => [
        atmDetailsAtmId,
        transactionsGraph,
        model,
        bank,
      ];
}
