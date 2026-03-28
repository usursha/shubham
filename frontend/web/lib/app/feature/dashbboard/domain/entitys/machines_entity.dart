import 'package:equatable/equatable.dart';

import '../../data/models/machine_data_response.dart';

class MachinesEntity extends Equatable{
  final MachinesDataResponse machinesResponse;


  const MachinesEntity({required this.machinesResponse});


  @override
  List<Object?> get props => [machinesResponse];

}