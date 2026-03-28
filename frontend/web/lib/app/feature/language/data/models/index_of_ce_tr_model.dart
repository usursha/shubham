import '../../domain/entities/index_of_ce_tr.dart';

class IndexOfCETranslationModel extends IndexOfCETranslation {
  const IndexOfCETranslationModel({
    required super.sampattiTxnVsTarget,
    required super.downMachines,
  });

  factory IndexOfCETranslationModel.fromJson(Map<String, dynamic> json) {
    return IndexOfCETranslationModel(
      sampattiTxnVsTarget: json['Index-of-CE.Sampatti-TXN-vs-Target'] ?? '',
      downMachines: json['Index-of-CE.Down-Machines'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Index-of-CE.Sampatti-TXN-vs-Target': sampattiTxnVsTarget,
      'Index-of-CE.Down-Machines': downMachines,
    };
  }
}
