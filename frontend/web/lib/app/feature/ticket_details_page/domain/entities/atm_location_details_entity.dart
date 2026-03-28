import 'package:equatable/equatable.dart';
import 'package:ops360/app/feature/ticket_details_page/data/models/atm_location_response_model.dart';

class AtmLocationDetailsEntity extends Equatable {
  final AtmLocationResponseModel atmLocationResponseModel;

  const AtmLocationDetailsEntity({required this.atmLocationResponseModel});

  @override
  List<Object?> get props => [atmLocationResponseModel];
}
