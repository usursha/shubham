import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/mtd_uptime_response_model.dart';

class MtdUptimeEntity extends Equatable {
  final MtdUptimeResponseModel mtdUptimeResponseModel;

  const MtdUptimeEntity({required this.mtdUptimeResponseModel});

  @override
  List<Object?> get props => [mtdUptimeResponseModel];
}
