import 'package:equatable/equatable.dart';

import '../../data/models/date_range_response_model.dart';

class DateRangeEntity extends Equatable{

  final DateRangeMappedAtmResponseModel dateRangeMappedAtmResponseModel;

  const DateRangeEntity({required this.dateRangeMappedAtmResponseModel});

  @override
  List<Object?> get props => [dateRangeMappedAtmResponseModel];

}