import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/dashbboard/data/models/mtd_uptime_response.dart';

class DashboardEntity extends Equatable{

  List<CmWiseBankList> mtdUptimeResponse;

  DashboardEntity({required this.mtdUptimeResponse});




  @override
  List<Object?> get props => [mtdUptimeResponse];

}