import 'package:equatable/equatable.dart';

import '../../data/models/month_model.dart';

class MonthListEntity extends Equatable{

  final List<MonthModel> monthModelList;
  const MonthListEntity({required this.monthModelList});


  @override
  List<Object?> get props => [monthModelList];
}