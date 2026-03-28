import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_details/data/model/mtd_uptime_response.dart';


class MTDUptimeEntity extends Equatable{
  final MtdUptimeResponse mtdUptimeResponse;


  const MTDUptimeEntity({required this.mtdUptimeResponse});


  @override
  List<Object?> get props => [mtdUptimeResponse];

}