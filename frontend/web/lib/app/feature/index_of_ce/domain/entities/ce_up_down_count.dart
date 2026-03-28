// domain/ce_up_down_count.dart
import 'package:equatable/equatable.dart';

import '../../data/models/ce_up_down_count_model.dart';

class CEUpDownCount extends Equatable {
  final int downAtm;
  final int upAtm;
  final int totalAtm;

  const CEUpDownCount({
    required this.downAtm,
    required this.upAtm,
    required this.totalAtm,
  });

  @override
  List<Object> get props => [downAtm, upAtm, totalAtm];
}




extension CEUpDownCountModelX on CEUpDownCountModel {
  CEUpDownCount toEntity() => CEUpDownCount(
        downAtm: downAtm,
        upAtm: upAtm,
        totalAtm: totalAtm,
      );
}
