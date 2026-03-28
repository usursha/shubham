import 'package:equatable/equatable.dart';

import '../../data/models/ce_mtd_uptime_model.dart';

class CeMtdUptime extends Equatable {
  final String id;
  final List<CeWiseBankItem> ceWiseBankList;

  const CeMtdUptime({
    required this.id,
    required this.ceWiseBankList,
  });

  @override
  List<Object?> get props => [id, ceWiseBankList];
}

class CeWiseBankItem extends Equatable {
  final int srNo;
  final String bankName;
  final num mtdUptime;
  final String dateTime;

  const CeWiseBankItem({
    required this.srNo,
    required this.bankName,
    required this.mtdUptime,
    required this.dateTime,
  });

  @override
  List<Object?> get props => [srNo, bankName, mtdUptime, dateTime];
}


extension MtdUptimeModelX on CEMtdUptimeModel {
  CeMtdUptime toEntity() => CeMtdUptime(
        id: id,
        ceWiseBankList: ceWiseBankList
            .map((e) => CeWiseBankItem(
                  srNo: e.srNo,
                  bankName: e.bankName,
                  mtdUptime: e.mtdUptime,
                  dateTime: e.dateTime,
                ))
            .toList(growable: false),
      );
}