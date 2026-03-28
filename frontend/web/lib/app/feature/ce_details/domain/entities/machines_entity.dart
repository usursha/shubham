import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ce_details/data/model/machine_data_response.dart';

class MachinesEntity extends Equatable{
  final MachinesDataResponse machinesResponse;


  const MachinesEntity({required this.machinesResponse});


  @override
  List<Object?> get props => [machinesResponse];

}