import 'package:equatable/equatable.dart';

import '../../data/models/mtd_uptime_response.dart';

class MTDUptimeEntity extends Equatable{
  final MtdUptimeResponse mtdUptimeResponse;


  const MTDUptimeEntity({required this.mtdUptimeResponse});


  @override
  List<Object?> get props => [mtdUptimeResponse];

}