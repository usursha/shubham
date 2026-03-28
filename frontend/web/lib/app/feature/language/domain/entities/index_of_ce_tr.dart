import 'package:equatable/equatable.dart';

class IndexOfCETranslation extends Equatable {
  final String sampattiTxnVsTarget;
  final String downMachines;

  const IndexOfCETranslation({
    required this.sampattiTxnVsTarget,
    required this.downMachines,
  });

  @override
  List<Object?> get props => [
        sampattiTxnVsTarget,
        downMachines,
      ];
}